Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561F8606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wW3KFWKd;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=uHah80xp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bPev6O9hjnVH2PkpmSTjARphcAcOFY1OXiHPqlATsaQ=; b=wW3KFWKdqkQILCaYu0PFpxso5x
	bA6jZaXjCs0qcBD8biaVHlSlMFxOkYbnyb/kcuJmF9KD7JSqqqMw1/d4fN9rQRScKlS7WtnsQvodu
	4f66g3aZXkUWuPICFueXDjcSsSZLgt+koyl+0GUu4J0s628PbFGP9uAD8/ieRqaMx7Jdm1R4vwOC/
	yJBvagDU8O2tJ5EJ3xR23qLOJh/7JCk6emVz0RWTT5U3GfVbnZLpEHUY4PU6qrn6rM3LUvLCbo6Fq
	BhEGfBPuA+pyGWjXcyCsgm1ZuKMViOSfJpfWlYcBWYVHx/+dCJPfECWAIMOPhsMwLYKC9TW0oFVMd
	3nO88Elw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4JY-00000007NFC-45DJ;
	Mon, 14 Dec 2026 11:33:56 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4JV-00000007NDh-3o8P;
	Mon, 14 Dec 2026 11:33:56 +0000
Received: from ideasonboard.com (93-46-82-201.ip106.fastwebnet.it [93.46.82.201])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0496AC59;
	Mon, 14 Dec 2026 12:31:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797247863;
	bh=M8idmkZVmJvJBPTRovISoJQ16W7H4Z0CXErK+LrTctI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=uHah80xphSFvQbFMrzd3Ied3OMLgNunaT+RPrwIwT1FQSIvEBdvl+jHEqdylWzCZl
	 kEMZTTl25eug9Y5auY1ETlgSmq3iXgz1cCMZp6dw8L/K6adYFb8aELgi1SGL/bYPI6
	 SsXkG9GIDIOx7I+IYUEqcazWDathOvLHiYGAG3jU=
Date: Mon, 14 Dec 2026 12:33:47 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: John Cox <jc@kynesim.co.uk>
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Tomasz Figa <tfiga@chromium.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Hans Verkuil <hverkuil@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Subject: Re: [PATCH v2 00/27] media: Add support for multi-context operations
Message-ID: <ax_RoSzvz-DqdZlK@zed>
References: <20250724-multicontext-mainline-2025-v2-0-c9b316773486@ideasonboard.com>
 <CAFyCYyMC-j+9CxyJ+POOC55eHsv7cB9jKogpLF5KVv6TZouFcg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAFyCYyMC-j+9CxyJ+POOC55eHsv7cB9jKogpLF5KVv6TZouFcg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_033354_255711_65F18D38 
X-CRM114-Status: GOOD (  52.36  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi John,

On Thu, Aug 20, 2026 at 05:09:41PM +0100, John Cox wrote:
> >
> > Modern ISPs are designed to handle multiple "streams" of data, not necessarily
> > related to the same image or video stream.
> >
> > The hardware resources are generally time-multiplexed between different
> > execution contexts at the hardware or firmware level and in order to operate the
> > ISP with multiple video sources it is necessary for drivers to keep track of
> > per-context data and resources.
> >
> > In V4L2 the M2M framework supports multiple contexts through multiple opens of
> > the same video device. This doesn't however support drivers exposing multiple
> > video devices and sub-devices. Several out-of-tree drivers implement
> > multi-context support by registering multiple 'logical' instances of the same
> > media graph, one for each context. This effectively multiplies the number of
> > video device nodes and subdevice nodes. Userspace applications open one media
> > graph instance and operate on the corresponding video devices, under the
> > impression of dealing with a dedicated instance of the sole underlying hardware
> > resource.
> >
> > This solution is however a short term hack, it doesn't scale well when the
> > number of contexts grow. ISPs such as the Mali C55 have been designed to process
> > 8 cameras concurrently, and other ISPs may do more.
> >
> > For this reason, a solution to expose and manage multiple execution contexts
> > without duplicating the number of media, video and sub-devices registered to
> > userspace is needed to improve support for multi-context devices in V4L2.
> >
> > The series enables userspace to multiplex the usage of a media device and of
> > video devices without duplicating the number of devnodes in userspace, by
> > introducing the following concept in the framework:
> >
> > - Media Device Context: a context created at media-device open time and stored
> >   in the media-fh file handle. To a media device context is associated a list
> >   of media entity contexts which are 'bound' to it.
> >
> > - Video Device Context: represents an isolated execution context of a
> >   video device. By storing the data and the configuration of a video
> >   device userspace is allowed to effectively multiplex the usage of a
> >   device node.
> >
> > - Video Subdevice Context: represents an isolated execution context of
> >   v4l2 subdevice. It stores that subdev state which is now available in
> >   three locations:
> >   - in the file handle: for TRY formats
> >   - in the subdevice: for ACTIVE formats to support operations of subdevices
> >     drivers that do not implement context support
> >   - in the subdevice default context: for ACTIVE formats to support
> >     operations of subdevice drivers that implement context support and
> >     are operated by non-context-aware userspace
> >   - in the subdevice file-handle context: for ACTIVE formats to support
> >     operations of subdevices drivers that implement context support and
> >     are  bound to a media device context
> >
> >   Both the Video Device Context and the V4L2 Subdevice
> >   Context extend the Media Entity Context base type so that the MC and
> >   V4L2 layers are kept independent one from each other.
> >
> > - A Video Device Context is created by a new ioctl VIDIOC_BIND_CONTEXT and is
> >   stored in the v4l2-fh file handle.
> >
> > - A V4L2 Subdevice context is created by a new ioctl
> >   VIDIOC_SUBDEV_BIND_CONTEXT and is stored in the v4l2_subdev_fh file
> >   handle.
> >
> >   The VIDIOC_BIND_CONTEXT and VIDIOC_SUBDEV_BIND_CONTEXT ioctls associates a
> >   Video/Subdevice Context to a Media Device Context. By binding a set of video
> >   devices and subdevices to a media device context userspace can create several
> >   isolated 'execution contexts' which can be operated independently one from
> >   each other.
> >
> > - A V4L2 Video Device and V4L2 Subdevice default context is made
> >   created to allow drivers that implement multi-context support but are
> >   operated by userspace that is not context aware (IOW doesn't call
> >   VIDIOC_BIND_CONTEXT).
> >
> > The first 20 patches implement the above described changes in the
> > framework:
> >
> >   media: v4l2-subdev: Validate media links with context
> >   media: mc-entity: Add link_validate_context
> >   media: media-entity: Support context in pipeline_start
> >   media: v4l2-subdev: Get state from context
> >   media: v4l2-subdev: Add subdev state accessor helpers
> >   media: v4l2_subdev: Introduce default context
> >   media: Documentation: Add VIDIOC_SUBDEV_BIND_CONTEXT
> >   media: v4l2-subdv: Introduce VIDIOC_SUBDEV_BIND_CONTEXT
> >   media: v4l2-subdev: Introduce v4l2 subdev context
> >   media: videobuf2-v4l2: Support vb2_queue embedded in a context
> >   media: v4l2-dev: Add video_device_context_from_queue()
> >   media: v4l2-dev: Add video_device_context_from_file()
> >   media: Introduce default contexts
> >   media: v4l2-dev: Documentation: Add VIDIOC_BIND_CONTEXT
> >   media: v4l2-ioctl: Introduce VIDIOC_BIND_CONTEXT
> >   media: v4l2-dev: Introduce video device context
> >   media: media-device: Introduce media device context
> >   media: media-entity: Introduce media_entity_context
> >   media: mc: Maintain a list of open file handles in a media device
> >   media: mc: Add per-file-handle data support
> >
> > For testing the implementation I used a Raspberry Pi5, implementing
> > support for multiple contexts in the ISP driver. The PiSP BE driver
> > however only implements video devices, as the single ISP subdev is not
> > exposed to userspace and doesn't require any configuration. To test the
> > V4L2 subdev context operations I had to first expose the ISP subdev to
> > userspace and implement link validation and pipeline allocation for it.
> > This is implemented in the following 6 patches NOT FOR INCLUSION in
> > mainline but just here for reference
> >
> >  [DNI] media: pisp_be: Register devnode to userspace
> >  [DNI] media: pisp_be: Implement link validation
> >  [DNI] media: pisp_be: Implement set/get_pad_fmt
> >  [DNI] media: pisp_be: Add support for subdev state
> >  [DNI] media: pisp_be: Start and stop the media pipeline
> >
> > Finally, the last patch (again NOT FOR INCLUSION) ports the ISP driver
> > to support multi-context operations and provides a reference for the
> > multi-context API usage by drivers:
> >
> >  [DNI] media: pisp_be: Add support for multi-context
> >
> > The multi-context support has been tested with a version of libcamera
> > that binds all video devices and the ISP subdevice in an execution
> > context and allows to stream two cameras at the same time using the same
> > media graph.
> >
> > In order to validate the fact that introducing context support in
> > drivers doesn't break existing userspace which is not context-aware,
> > capturing from a single camera with [mainline libcamera + ISP subdev
> > configuration] has been tested as well.
> >
> > CI pipeline:
> > - https://gitlab.freedesktop.org/linux-media/users/jmondi/-/pipelines/1472617
> > - checkpatch errors are due to "DNI" prefix in last patches
> > - static check errors seems unrelated to this set of patches but to
> >   existing code
> > - checkpatch error are due to the usage of "Generic" which checkpatch
> >   doesn't like
> >
> > Branch for testing:
> > - kernel patches:
> >   https://gitlab.freedesktop.org/linux-media/users/jmondi/-/commits/multicontext/mainline/2025
> > - libcamera multi-context:
> >   https://git.libcamera.org/libcamera/jmondi/libcamera.git/log/?h=multicontext/rpi/mc
> > - libcamera single context:
> >   https://git.libcamera.org/libcamera/jmondi/libcamera.git/log/?h=multicontext/rpi/subdev-no-multi-context
> >
> > Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
> > ---
> > Changes in v2:
> > - Add "media: uapi: Add 'flags' to media_device_info"
> > - Fix robots complaints by protecting users of symbols only defined if
> >   CONFIG_MEDIA_CONTROLLER with pre-processor guards
> > - Link to v1: https://lore.kernel.org/r/20250717-multicontext-mainline-2025-v1-0-81ac18979c03@ideasonboard.com
> >
> > rfc->v1 Compared to the RFC version sent in September 2024:
> >   - Implement support for V4L2 Subdevice context
> >   - Implement context-aware pipeline start and link validation
> >   - Break out from Sakari's media lifetime series the only 2 required
> >     patches that introduce media_device_fh
> >   - Test the BE ISP subdevice by implementing support for the ISP
> >     subdevice in the BE driver
> >
> > ---
> > Jacopo Mondi (25):
> >       media: media-entity: Introduce media_entity_context
> >       media: media-device: Introduce media device context
> >       media: v4l2-dev: Introduce video device context
> >       media: v4l2-ioctl: Introduce VIDIOC_BIND_CONTEXT
> >       media: Documentation: Add VIDIOC_BIND_CONTEXT
> >       media: v4l2-dev: Introduce default contexts
> >       media: v4l2-dev: Add video_device_context_from_file()
> >       media: v4l2-dev: Add video_device_context_from_queue()
> >       media: videobuf2-v4l2: Support vb2_queue embedded in a context
> >       media: v4l2-subdev: Introduce v4l2 subdev context
> >       media: v4l2-subdev: Introduce VIDIOC_SUBDEV_BIND_CONTEXT
> >       media: Documentation: Add VIDIOC_SUBDEV_BIND_CONTEXT
> >       media: v4l2_subdev: Introduce default context
> >       media: v4l2-subdev: Add subdev state accessor helpers
> >       media: v4l2-subdev: Get state from context
> >       media: media-entity: Support context in pipeline_start
> >       media: mc-entity: Add link_validate_context
> >       media: v4l2-subdev: Validate media links with context
> >       media: uapi: Add 'flags' to media_device_info
> >       [DNI] media: pisp_be: Start and stop the media pipeline
> >       [DNI] media: pisp_be: Add support for subdev state
> >       [DNI] media: pisp_be: Implement set/get_pad_fmt
> >       [DNI] media: pisp_be: Implement link validation
> >       [DNI] media: pisp_be: Register devnode to userspace
> >       [DNI] media: pisp_be: Add support for multi-context
> >
> > Laurent Pinchart (1):
> >       media: mc: Add per-file-handle data support
> >
> > Sakari Ailus (1):
> >       media: mc: Maintain a list of open file handles in a media device
> >
> >  .../media/mediactl/media-ioc-device-info.rst       |   6 +-
> >  .../userspace-api/media/mediactl/media-types.rst   |  13 +
> >  .../userspace-api/media/v4l/user-func.rst          |   2 +
> >  .../media/v4l/vidioc-bind-context.rst              |  80 +++
> >  .../media/v4l/vidioc-subdev-bind-context.rst       |  81 +++
> >  drivers/media/common/videobuf2/videobuf2-v4l2.c    | 139 ++--
> >  drivers/media/mc/mc-device.c                       | 213 +++++-
> >  drivers/media/mc/mc-devnode.c                      |  20 +-
> >  drivers/media/mc/mc-entity.c                       | 220 +++++-
> >  .../media/platform/raspberrypi/pisp_be/pisp_be.c   | 775 ++++++++++++++++-----
> >  drivers/media/v4l2-core/v4l2-dev.c                 | 158 ++++-
> >  drivers/media/v4l2-core/v4l2-device.c              |  11 +-
> >  drivers/media/v4l2-core/v4l2-fh.c                  |   1 +
> >  drivers/media/v4l2-core/v4l2-ioctl.c               |  72 ++
> >  drivers/media/v4l2-core/v4l2-subdev.c              | 414 ++++++++++-
> >  include/media/media-device.h                       | 230 ++++++
> >  include/media/media-devnode.h                      |  21 +-
> >  include/media/media-entity.h                       | 163 ++++-
> >  include/media/media-fh.h                           |  37 +
> >  include/media/v4l2-dev.h                           | 252 +++++++
> >  include/media/v4l2-fh.h                            |   3 +
> >  include/media/v4l2-ioctl.h                         |   7 +
> >  include/media/v4l2-subdev.h                        | 293 ++++++--
> >  include/uapi/linux/media.h                         |   6 +-
> >  include/uapi/linux/v4l2-subdev.h                   |  11 +
> >  include/uapi/linux/videodev2.h                     |  11 +
> >  26 files changed, 2890 insertions(+), 349 deletions(-)
> > ---
> > base-commit: d968e50b5c26642754492dea23cbd3592bde62d8
> > change-id: 20250716-multicontext-mainline-2025-3479c7c24b7a
> >
> > Best regards,
> > --
> > Jacopo Mondi <jacopo.mondi@ideasonboard.com>
>
> Thanks for this patchset - I've been writing a driver (not ready for upstreaming
> for several reasons), and it works well to enable processing several streams
> at once. I would be interested in seeing it finished. I have however spotted
> a number of issues which I will address against the relevant patches.

I've finally completed the work on the next version and I've taken all
your suggestions in, I even stumbled on one oooops due to an issue you
had reported, so thanks a lot for your inputs and testing!

v3 will come shortly with a few additions and pi4 support along with
pi5. I'll make sure to cc you on that.

Thanks
  j

>
> Regards
>
> John Cox

