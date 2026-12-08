Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB27606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AH+tadhu;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OeXjk0TT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=T4xZyc7+veWFbjSCXRW5FGrqqUcsfxOMYKVlMKv3I1M=; b=AH+tadhuF6IUpL1AEd5EfLvkAi
	StMiVfNoZeQOhPt+fN/dlXt5zX0HFLoNdouWInw7fY2Wutkr0Nz7euMd49TXTiVrd4fOs4npnbH2d
	GzWQiKhjgLnhwQ6BEfJh3iEQ2HdbDwRo9JQAxRbgDtOFvYU1cwG2JM/Xb78KuRoPOYOsfgssXdxa1
	XLTfsExPibr6MK5w1oruWuCtd+GE2QXahIrpKhvwEqf3bQqbP5gLRflskSe231aLHJQOOHA2cN70Y
	afcS0T1VnJjDqjHD/J0TWHfH3Ka7RUXqvba9B4SucEijyuNeIARz0ldI5ypmNDHa69PrA8YRRvmR9
	dYmJmT6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2EK-0000000AJvv-2MGj;
	Tue, 08 Dec 2026 20:56:08 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2E5-0000000AJsb-0aQi;
	Tue, 08 Dec 2026 20:56:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796763347;
	bh=TwcgDhdp9BbWYTY3jEK3Db7QnUrVtpUmeR8Ct3Uthoo=;
	h=From:Subject:Date:To:Cc:From;
	b=OeXjk0TT5ENzXjvYaXAgB8Xc4UPVDCksOsz7hn4f5sCk62a+JE+uBWtH86/mvMA2O
	 qEuwkrH9E1kqFx4Xf0JNH9rb4qMiATQ1i6i0XfxcMIcRMBtAiwqmRc/HS+uM8BI0T2
	 vpnb0ss47zTaUVtDElqO5WqxDXJ6tR4oULsEDZdGJFhiHSYbW6VJim5RgmuvBsfymM
	 IotjYLd7V27LR3gaX6I9ykkVWskqtiUMmhoI1qUdhiWc3w5wacPm5QymzwR4KJRK9E
	 qddWAwsRekN1mM7ptA4z9ZgdDSYGnwjcoVYeIO/oBOiJW/tXgl0XmLN1YJKDyL7+Yt
	 wj8wKC+mUMlIQ==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4AF6E17E0CF4;
	Tue, 08 Dec 2026 21:55:46 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Subject: [PATCH v6 0/6] media: Add fdinfo support for v4l2 drivers
Date: Tue, 08 Dec 2026 15:55:29 -0500
Message-Id: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23Qy07DMBAF0F+pvMbIHsevrvgPxMKPMTUKMUqKB
 ary79hFUESyvNLMuZq5kAXnjAs5Hi5kxpqXXKYW1N2BhJObnpHm2DIBBoopzmgdRqAuRppinlK
 hTluWAjovwJK29TZjyh9X8fHpOy/v/gXDuTN94pSXc5k/r5WV97kfHTZ65ZRRDQI4dz4YxR9CG
 Ufny+zuQ3klvaHCX0NvDWhGBGvQmoBMuT1D3AzN1NYQ3ZBSSWVCEgb3jOHX4Bzk1hiaATFokVy
 0VsCeIW8GsJ1bZDOUkLH9OzKU/r+xrusXcQK609QBAAA=
X-Change-ID: 20260610-v4l2-add-fdinfo-a790fceab329
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, 
 Christopher Healy <healych@amazon.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_125553_410954_6F17A1FF 
X-CRM114-Status: GOOD (  23.25  )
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
X-Spam-Status: No, score=-24.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fdinfo is useful to poll information from the driver.
Unlike the ftrace interface, it lets userspace tools get a snapshot of
the state of the driver at their own pace, instead of getting events for
each driver status change.

This works better to get information like HW usage time or clock
frequencies, as well as memory usage.
This patch set focuses on mem2mem drivers that are per-frame based and
an implementation is proposed for the Verisilicon Hantro and Rockchip
rkvdec drivers, limited to main clock frequency and HW usage time, as
well as HW cycles counting in Hantro.

Even though it is not used yet, per core fields are appended with 
`-<core_id>` to support multi-core drivers.

To ease support in drivers, a v4l2_metrics struct is added.
It stores metrics information and provides helper functions to write
the fdinfo file in a standard way.

A client-id is introduced in v4l2-core, attached to each new v4l2_fh.
This allows userspace to identify streams and avoid accounting metrics
mutliple times after the streaming program forks or uses dup().
It makes pid+fd not right to identify a stream, so this field will also
be used in the ftrace and memory tracking patch sets.

An example of usage of this from userspace is implemented in v4l2top:

https://github.com/cazou/v4l2top (Check the upstream branch)

checkpatch.pl warning: The 2 arguments in the show_fdinfo callback
definition are kept unnamed to match with the rest of the struct
definition.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
Changes in v6:
- Fix show_fdinfo kernel-doc: it is a procfs callback, not a syscall, and
  document its locking constraints
- Print "v4l2-driver" from the v4l2 core using the parent device driver
  name, falling back to v4l2_dev->name
- Hold videodev_lock while calling the driver show_fdinfo callback to
  avoid racing with device removal
- docs: Fix rendering of "\t" and "\n" in the ABI file
- docs: Document the "<key>:\t<value>\n" line format, drop "strictly"
  monotonic, mark usage-time and maxfreq keys optional in the ABI
- v4l2-metrics: Use a fixed array of up to 32 cores instead of an
  allocation, drop v4l2_metrics_exit()
- v4l2-metrics: v4l2_metrics_set_core_count() returns -EINVAL above
  V4L2_METRICS_MAX_CORES
- v4l2-metrics: Drop has_hw_usage_cycles, show cycles once the counter is
  non-zero (fixes a data race)
- v4l2-metrics: Rename v4l2_metrics_show_max_cur_freq() to
  v4l2_metrics_show_cur_max_freq()
- v4l2-metrics: Add kernel-doc for exported functions, drop unused
  includes
- hantro: Only account time while the hardware is running
- hantro: Report the encoder clock for encoder contexts on rk3066
- Link to v5: https://patch.msgid.link/20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com

Changes in v5:
- Rebase on v7.4-rc5
- Added a client-id to unikely identify streams
- Store 64 bit metrics in atomic64_t to avoid tearing in 32 bits kernels
- Introduce a v4l2_core_metrics struct to store per-core information
- Check video device registration before accessing fields in shw_fdinfo
- Replace v4l2_metrics_show_clock() by v4l2_metrics_show_max_cur_freq()
- Let drivers set core count
- Update metrics per core
- Don't use ctx after free in drivers
- rkvdec: manage possibly missing clock
- Fix a few style issues
- Link to v4: https://patch.msgid.link/20261125-v4l2-add-fdinfo-v4-0-2dc73fad9932@collabora.com

Changes in v4:
- Rebase on master branch
- Add missing documenation fields
- Fix missing indentation spaces
- Link to v3: https://patch.msgid.link/20260706-v4l2-add-fdinfo-v3-0-d556568cf38e@collabora.com

Changes in v3:
- Rename the fdinfo key prefix from "media-" to "v4l2-", and "stats" to
  "metrics"
- Restructure the documentation to have mandatory and optional keys
- Add core ID to fields
- Add HW cycles count support
- Add ABI documentation
- Link to v2: https://patch.msgid.link/20260617-v4l2-add-fdinfo-v2-0-d298e98ce06a@collabora.com

Changes in v2:
- Simplify key/value pairs by removing repeated <eng> suffix
- Add media type support
- Add v4l2_stats helpers
- Add support in rkvdec too
- Link to v1: https://patch.msgid.link/20260612-v4l2-add-fdinfo-v1-0-723211abc861@collabora.com

To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Detlev Casanova <detlev.casanova@collabora.com>
To: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
To: Heiko Stuebner <heiko@sntech.de>
Cc: kernel@collabora.com
Cc: linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org

---
Christopher Healy (2):
      docs: media: add documentation for V4L2 driver usage metrics
      media: hantro: Add per-context fdinfo usage metrics

Detlev Casanova (4):
      media: v4l2: Add callback for show_fdinfo
      media: v4l2-core: Add a unique client ID to v4l2_fh
      media: v4l2-core: Add v4l2-metrics interface
      media: rkvdec: Add per-context fdinfo usage metrics

 Documentation/ABI/testing/procfs-fdinfo-v4l2       | 182 +++++++++++++++++++
 .../userspace-api/media/drivers/index.rst          |   1 +
 .../media/drivers/v4l2-usage-metrics.rst           | 195 +++++++++++++++++++++
 drivers/media/platform/rockchip/rkvdec/rkvdec.c    |  26 +++
 drivers/media/platform/rockchip/rkvdec/rkvdec.h    |   1 +
 drivers/media/platform/verisilicon/hantro.h        |   7 +
 drivers/media/platform/verisilicon/hantro_drv.c    |  43 ++++-
 drivers/media/platform/verisilicon/hantro_hw.h     |   2 +
 .../platform/verisilicon/rockchip_vpu981_regs.h    |   1 +
 .../media/platform/verisilicon/rockchip_vpu_hw.c   |   8 +-
 drivers/media/v4l2-core/Makefile                   |   2 +-
 drivers/media/v4l2-core/v4l2-dev.c                 |  29 +++
 drivers/media/v4l2-core/v4l2-fh.c                  |   6 +
 drivers/media/v4l2-core/v4l2-metrics.c             | 111 ++++++++++++
 include/media/v4l2-dev.h                           |   6 +
 include/media/v4l2-fh.h                            |   6 +
 include/media/v4l2-metrics.h                       | 125 +++++++++++++
 17 files changed, 746 insertions(+), 5 deletions(-)
---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20260610-v4l2-add-fdinfo-a790fceab329

Best regards,
--  
Detlev Casanova <detlev.casanova@collabora.com>


