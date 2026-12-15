defmodule ItsmWeb.CommonKCreateVmLive.Components do
  alias ItsmWeb.LiveUtils
  use ItsmWeb, :html

  attr :id, :string, required: true
  attr :attachments_count, :integer, required: true
  slot :inner_block, required: true

  def attachments_section(assigns) do
    ~H"""
    <div class="mt-8">
      <h2 class="text-lg font-semibold text-zinc-700 mb-4">첨부파일 ({@attachments_count})</h2>
      
      <div id={@id} class="grid grid-cols-2 sm:grid-cols-4 md:grid-cols-6 gap-3" phx-update="stream">
        {render_slot(@inner_block)}
      </div>
    </div>
    """
  end

  attr :id, :string, required: true
  attr :attachment, :any, required: true, doc: "%Itsm.Attachments.attachment{}"
  attr :live_action, :atom, default: :view
  attr :target, :any, default: nil

  def attachment(assigns) do
    ~H"""
    <div id={@id} class="relative group">
      <div
        class="group relative border border-zinc-200 rounded-lg overflow-hidden hover:shadow-md transition-shadow cursor-pointer"
        phx-click="view_attachment"
        phx-value-filename={@attachment.filename}
        phx-value-id={@attachment.id}
      >
        <div class="aspect-square bg-zinc-100">
          <img
            src={~p"/attachments/download/#{@attachment.id}"}
            alt={@attachment.filename}
            class="w-full h-full object-cover"
          />
        </div>
        
        <div class="p-2 bg-white">
          <p class="text-xs text-zinc-700 truncate">{@attachment.filename}</p>
          
          <p class="text-xs text-zinc-400">{LiveUtils.format_file_size(@attachment.byte_size)}</p>
        </div>
        
        <div class="absolute inset-0 bg-black/50 opacity-0 group-hover:opacity-100 transition-opacity flex items-center justify-center">
          <.icon name="hero-magnifying-glass-plus" class="w-8 h-8 text-white" />
        </div>
      </div>
      
      <.button
        :if={@live_action == :edit}
        class="top-2 right-2 p-1 bg-white/80 rounded-full opacity-0 group-hover:opacity-100 transition-opacity hover:bg-red-50"
        phx-click="delete_attachment"
        phx-value-id={@attachment.id}
        phx-target={@target}
        data-confirm="정말로 이 첨부파일을 삭제하시겠습니까?"
      >
        <.icon name="hero-x-mark" class="w-6 h-6 text-red-600" />
      </.button>
    </div>
    """
  end

  def comments_section(assigns) do
    ~H"""
    <div class="mt-8 bg-white rounded-lg shadow-sm border border-slate-200 p-6">
      <div class="text-lg font-semibold text-slate-900 mb-4">Activity & Comments</div>
      
      <div id="comments" phx-update="stream">
        <.comment_item :for={{dom_id, comment} <- @streams.comments} comment={comment} id={dom_id} />
      </div>
    </div>
    """
  end

  attr :id, :string, required: true
  attr :comment, Itsm.Comments.Comment, required: true
  attr :on_click, :string, default: "view_comment_file"
  attr :file_viewer_id, :string, default: "file_viewer"

  def comment_item(assigns) do
    ~H"""
    <div id={@id} class="space-y-3">
      <!-- [댓글 1] 첨부파일이 있는 댓글 -->
      <div class="card bg-base-100 border border-base-200 p-4 shadow-sm">
        <div class="flex gap-3 items-start">
          <div class="avatar avatar-placeholder">
            <div class="bg-secondary text-secondary-content w-8 rounded-full uppercase">
              <span class="text-xs">{String.first(@comment.user.display_name)}</span>
            </div>
          </div>
          
          <div class="flex-1 space-y-1">
            <div class="flex items-center justify-between">
              <span class="font-semibold text-sm">{@comment.user.display_name}</span>
              <span
                id={"comment-#{@id}-timestamp"}
                class="text-xs text-base-content/50"
                phx-hook="LocalTime.ToLocale"
                utc-value={@comment.inserted_at}
              ></span>
            </div>
            
            <p class="text-sm">{@comment.comment}</p>
            <!-- 첨부파일 영역 -->
            <div class="pt-2">
              <div
                :for={attachment <- @comment.attachments}
                phx-click={@on_click}
                phx-value-view-file-id={attachment.id}
                phx-value-view-filename={attachment.filename}
                phx-value-file-viewer-id={@file_viewer_id}
                class="inline-flex items-center gap-2 bg-base-200 hover:bg-base-300 px-3 py-1.5 rounded-lg text-xs cursor-pointer border border-base-300"
              >
                <.icon name="hero-paper-clip" />
                <span class="font-medium">{attachment.filename}</span>
                <span class="text-base-content/50">({LiveUtils.format_file_size(attachment.byte_size)})</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end

  def comment_form(assigns) do
    ~H"""
    <.form for={@form} id="comment-form" phx-change="validate" phx-submit="save" class="mt-4">
      <.input field={@form[:comment]} type="textarea" placeholder="Comment..." />
      <div class="flex items-center justify-between py-2 px-3 border border-t-0 border-zinc-300 bg-zinc-50 rounded-b-lg">
        <div class="flex items-center gap-2">
          <label class="cursor-pointer inline-flex items-center gap-1 text-zinc-500 hover:text-blue-600 transition-colors p-1.5 rounded-md hover:bg-zinc-200">
            <.live_file_input upload={@uploads.attachment} class="hidden" />
            <.icon name="hero-arrow-up-on-square" class="w-5 h-5" />
            <span class="text-xs font-medium">파일 업로드</span>
          </label>
          
          <span
            :if={length(@uploads.attachment.entries) > 0}
            class="text-xs text-blue-600 font-semibold"
          >
            {length(@uploads.attachment.entries)}개 선택됨
          </span>
        </div>
         <.button phx-disable-with="Saving..." class="text-xs px-3 py-1.5">Add Comment</.button>
      </div>
      
      <p
        :for={err <- upload_errors(@uploads.attachment)}
        class="mt-1.5 flex gap-2 items-center text-sm text-error"
      >
        <.icon name="hero-exclamation-circle" class="size-5" /> {Phoenix.Naming.humanize(err)}
      </p>
      
      <div
        :if={length(@uploads.attachment.entries) > 0}
        class="mt-3 grid grid-cols-2 sm:grid-cols-4 gap-4"
      >
        <div
          :for={entry <- @uploads.attachment.entries}
          class="relative group border border-zinc-200 rounded-lg p-2 bg-white shadow-sm"
        >
          <div class="aspect-square bg-zinc-100 rounded-md overflow-hidden mb-2">
            <.live_img_preview entry={entry} class="w-full h-full object-cover" />
          </div>
          
          <p class="text-xs text-zinc-600 truncate px-1">{entry.client_name}</p>
          
          <p class="text-xs text-zinc-400">{LiveUtils.format_file_size(entry.client_size)}</p>
          
          <button
            type="button"
            phx-click="cancel-upload"
            phx-value-ref={entry.ref}
            class="absolute -top-2 -right-2 bg-red-500 text-white rounded-full w-5 h-5 flex items-center justify-center shadow-md hover:bg-red-600"
          >
            <.icon name="hero-x-mark" class="w-3 h-3" />
          </button>
          
          <p
            :for={err <- upload_errors(@uploads.attachment, entry)}
            class="mt-1.5 flex gap-2 items-center text-sm text-error"
          >
            <.icon name="hero-exclamation-circle" class="size-5" /> {Phoenix.Naming.humanize(err)}
          </p>
        </div>
      </div>
    </.form>
    """
  end

  attr :id, :string, default: "comment-form"
  attr :writer_name, :string, required: true, doc: "댓글 작성자 이름"
  attr :form, Phoenix.HTML.Form, required: true
  attr :comment_field, :atom, default: :comment
  attr :upload, Phoenix.LiveView.UploadConfig, required: true
  attr :rest, :global

  def comment_form_daisy_ui(assigns) do
    ~H"""
    <div class="card bg-base-100 border border-base-300 p-4 shadow-md">
      <.form
        for={@form}
        id={@id}
        {@rest}
        class="space-y-3"
      >
        <div class="flex items-start gap-3">
          <!-- 현재 로그인한 사용자 아바타 -->
          <div class="avatar avatar-placeholder">
            <div class="bg-primary text-primary-content rounded-full w-9 h-9">
              <span class="text-xs font-bold uppercase">{String.first(@writer_name)}</span>
            </div>
          </div>
          
          <div class="flex-1 space-y-3">
            <!-- 텍스트 입력창 -->
            <.input
              field={@form[@comment_field]}
              class="textarea textarea-bordered w-full resize-none focus:textarea-primary text-sm"
              rows="3"
              placeholder="Comment..."
            />
            <!-- 파일 첨부 및 버튼 영역 -->
            <div class="flex flex-wrap items-center justify-between gap-2 pt-1">
              <!-- daisyUI file-input -->
              <div class="flex items-center gap-2">
                <!-- daisyUI file-input을 내장한 LiveView 업로드 -->
                <label class="cursor-pointer">
                  <.live_file_input
                    upload={@upload}
                    class="file-input file-input-bordered file-input-sm file-input-primary text-xs w-full max-w-xs cursor-pointer"
                  />
                </label>
                <!-- 선택된 파일 개수 표시 -->
                <span
                  :if={length(@upload.entries) > 0}
                  class="badge badge-primary badge-sm font-semibold"
                >
                  {length(@upload.entries)}개 선택됨
                </span>
              </div>
              <!-- 등록 버튼 -->
              <.button
                phx-disable-with="Saving..."
                class="btn btn-primary btn-sm px-4 min-h-0 h-8"
              >
                Add Comment
              </.button>
            </div>
          </div>
        </div>
        
        <p
          :for={err <- upload_errors(@upload)}
          class="mt-1.5 flex gap-2 items-center text-sm text-error"
        >
          <.icon name="hero-exclamation-circle" class="size-5" /> {Phoenix.Naming.humanize(err)}
        </p>
        
        <div
          :if={length(@upload.entries) > 0}
          class="mt-3 grid grid-cols-2 sm:grid-cols-4 lg:grid-cols-5 gap-4"
        >
          <div
            :for={entry <- @upload.entries}
            class="card card-compact relative bg-base-100 border border-base-300 p-2 shadow-sm group"
          >
            <!-- 이미지 미리보기 영역 -->
            <figure class="aspect-square bg-base-200 rounded-lg overflow-hidden mb-2">
              <.live_img_preview entry={entry} class="w-full h-full object-cover" />
            </figure>
            <!-- 파일 정보 -->
            <div class="px-1 space-y-0.5">
              <p class="text-xs font-medium text-base-content truncate">
                {entry.client_name}
              </p>
              
              <p class="text-[10px] text-base-content/60">
                {LiveUtils.format_file_size(entry.client_size)}
              </p>
            </div>
            <!-- 삭제 버튼 -->
            <button
              type="button"
              phx-click="cancel-upload"
              phx-value-ref={entry.ref}
              class="btn btn-circle btn-xs btn-error absolute -top-2 -right-2 shadow-md text-white min-h-0 h-5 w-5 border-none"
            >
              <.icon name="hero-x-mark" class="w-3 h-3" />
            </button>
            <!-- 업로드 에러 표시 -->
            <p
              :for={err <- upload_errors(@upload, entry)}
              class="mt-1.5 flex items-center gap-1 text-xs text-error"
            >
              <.icon name="hero-exclamation-circle" class="w-4 h-4 shrink-0" />
              <span>{Phoenix.Naming.humanize(err)}</span>
            </p>
          </div>
        </div>
      </.form>
    </div>
    """
  end

  def attachment_modal(assigns) do
    ~H"""
    <.modal id="attachment-modal" show on_cancel={JS.push("close_attachment")}>
      <div class="text-center">
        <img
          src={~p"/attachments/download/#{@attachment.id}"}
          alt={@attachment.filename}
          class="max-h-[70vh] mx-auto rounded-lg"
        />
        <div class="mt-4 flex items-center justify-center gap-4">
          <span class="text-sm text-zinc-600">{@attachment.filename}</span>
          <a
            href={~p"/attachments/download/#{@attachment.id}"}
            download={@attachment.filename}
            class="inline-flex items-center gap-1 text-sm text-blue-600 hover:text-blue-800"
          >
            <.icon name="hero-arrow-down-tray" class="w-4 h-4" /> 다운로드
          </a>
        </div>
      </div>
    </.modal>
    """
  end

  attr :id, :string, default: "file_viewer"
  attr :view_file_id, :string, required: true
  attr :view_filename, :string, required: true

  def file_viewer(assigns) do
    ~H"""
    <.daisy_modal :if={@view_file_id not in [nil, ""]} id={@id} title={@view_filename}>
      <div class="text-center">
        <img
          src={~p"/attachments/download/#{@view_file_id}"}
          alt={@view_filename}
          class="max-h-[80vh] mx-auto rounded-lg object-contain"
        />
        <div class="mt-4 flex items-center justify-center gap-4">
          <.button
            href={~p"/attachments/download/#{@view_file_id}"}
            download={@view_filename}
            class="link link-primary link-hover flex items-center gap-1 text-sm "
          >
            <.icon name="hero-arrow-down-tray" class="w-4 h-4" /> {gettext("DownLoad")}
          </.button>
        </div>
      </div>
    </.daisy_modal>
    """
  end
end
