Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF5C606A6AA
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IZpbsVdm;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=d2UBJdGW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vlQRWghqma0oN4eELSkk5aeNISXEL2BhCVMs3E1b3mY=; b=IZpbsVdm/JxDlWBp73G33VDTO9
	spdOC+XyDQsA1pT69G+j26ji9NHiwa17Ww0y1ZbKyDcMUa9pBdHeJR/bUnDaYkmezsO13snONHe/Q
	YO1oJED3qd1M6TLQ/D1BoBQ3CMdhvAr7ghOlfiZlhcMlkkSP7NnHMAlKtuGCUlbO8Ryi2nudYu8Eg
	nYrLDWvK0IhIMSMf+DzCCj82CEdMEcCXUDjO7KGAle0GRFNJtc/d/5iD7AP7DeyDvbfUh4pPGYSuB
	/U/pvBb6fhPTwx8kgaaprX96zDtDkUKh/x+HYSKA4YNSG8FPyUUq4QB5iv9dQnGpvEJ52Mn4htq35
	qfb6VGBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKs0-0000000Cimd-3a5l;
	Wed, 09 Dec 2026 16:50:20 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKry-0000000Cill-22eN;
	Wed, 09 Dec 2026 16:50:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796835015;
	bh=hOSwkHCuskOQwtmu2OcCe6sFhKHlaTUML45yGrfeVy0=;
	h=From:Subject:Date:To:Cc:From;
	b=d2UBJdGW2yQmrFeKa9HfTcqwOBF8GBcUi9yj8QsHO+Yj1HtCcV3Q6fxYJHxi5V+3m
	 0zyiF9apKEOO27PTDIwjr++9LsGh/WlXfFIQK84R64DpZ1Sj0gxJwwhRlkhUTNrKGC
	 S4y+L/D5NDReJ2J9O8JZhj6Un8g8mn10TsIwtIP6889oElz2ZW3nXv9WPNr/u9hlYg
	 jK4gKyunlnAChgQ9DvcgIoXOHF8G2wpN/CaGC11OQL1VwiHJX4CuMkIbVcYB25fk0z
	 evlCF/zDY+p0jTNOXuzs/DzLDkk+Rui5UdjdOPRrE7fZBSi7QJo6QdqddNMommQdDh
	 dy79/cAuAjg9A==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 52DC317E0035;
	Wed, 09 Dec 2026 17:50:14 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Subject: [PATCH v7 0/6] media: Add fdinfo support for v4l2 drivers
Date: Wed, 09 Dec 2026 11:50:11 -0500
Message-Id: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23Qy07DMBAF0F+pvMbIHsevrvgPxMKPMTUKMXJKB
 Kry7zhF0ErO8koz52rmQmasGWdyPFxIxSXPuUwt6IcDCSc3vSLNsWUCDBRTnNFlGIG6GGmKeUq
 FOm1ZCui8AEva1kfFlL+u4vPLb54//RuG88ZsE6c8n0v9vlYufJv706HTF04Z1SCAc+eDUfwpl
 HF0vlT3GMo72RoWuDd0b0AzIliD1gRkyu0Z4mZopnpDbIaUSioTkjC4Zwz/Bucge2NoBsSgRXL
 RWgF7hrwZwHZukc1QQsb278hQ+j1D3RumN1QzkhaoQ9RS+e4f67r+AEnt6rUYAgAA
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
X-CRM114-CacheID: sfid-20261209_085018_717122_5A15BB56 
X-CRM114-Status: GOOD (  24.99  )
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

The V4L2 core reports the mandatory keys ("v4l2-driver",
"v4l2-driver-type" and "v4l2-client-id") for every V4L2 driver.

To ease support in drivers, a v4l2_metrics struct is added to v4l2_fh.
Drivers enable it with v4l2_fh_metrics_init() and it provides helper
functions to write per-core metrics in the fdinfo file in a standard
way.

A client-id is introduced in v4l2-core, attached to each new v4l2_fh.
This allows userspace to identify streams and avoid accounting metrics
multiple times after the streaming program forks or uses dup().
It makes pid+fd not right to identify a stream, so this field will also
be used in the ftrace and memory tracking patch sets.

An example of usage of this from userspace is implemented in v4l2top:

https://github.com/cazou/v4l2top (Check the upstream branch)

checkpatch.pl warning: The 2 arguments in the show_fdinfo callback
definition are kept unnamed to match with the rest of the struct
definition.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
Changes in v7:
- v4l2-metrics: Shrink struct v4l2_metrics in struct v4l2_fh by
  allocating the per-core counters only for drivers that enable metrics
- v4l2-metrics: Replace v4l2_metrics_set_driver_type() and
  v4l2_metrics_set_core_count() with v4l2_fh_metrics_init(), which
  returns an error, and drop V4L2_METRICS_MAX_CORES
- v4l2-metrics: Free the per-core counters in v4l2_fh_exit()
- v4l2-core: Print "v4l2-driver-type" and the per-core usage keys for
  every file handle, defaulting to "unknown" with no cores, and stop
  exporting v4l2_metrics_show()
- hantro, rkvdec: Enable metrics with v4l2_fh_metrics_init() and drop
  the v4l2_metrics_show() calls
- rkvdec: Call v4l2_fh_exit() on open() error paths
- docs: Document "v4l2-driver-type" as always provided by the core,
  with an "unknown" value
- docs: Move the cumulative and monotonic guarantee to the usage-time
  and usage-cycles keys (Nas Chung)
- docs: Treat a missing usage-cycles key as 0 when it appears in a
  later sample
- docs: Make frequency key optionality consistent, require maxfreq when
  usage-cycles is reported, and state which driver types the per-core
  keys apply to
- docs: Define the <uint> and <valstr> value types
- docs: Reference drm-usage-stats.rst by path to avoid an undefined
  label warning in media-only doc builds
- docs: Use tabs in the example output, matching the fdinfo format
- Link to v6: https://patch.msgid.link/20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com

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

 Documentation/ABI/testing/procfs-fdinfo-v4l2       | 205 ++++++++++++++++++++
 .../userspace-api/media/drivers/index.rst          |   1 +
 .../media/drivers/v4l2-usage-metrics.rst           | 214 +++++++++++++++++++++
 drivers/media/platform/rockchip/rkvdec/rkvdec.c    |  31 ++-
 drivers/media/platform/rockchip/rkvdec/rkvdec.h    |   1 +
 drivers/media/platform/verisilicon/hantro.h        |   7 +
 drivers/media/platform/verisilicon/hantro_drv.c    |  45 ++++-
 drivers/media/platform/verisilicon/hantro_hw.h     |   2 +
 .../platform/verisilicon/rockchip_vpu981_regs.h    |   1 +
 .../media/platform/verisilicon/rockchip_vpu_hw.c   |   8 +-
 drivers/media/v4l2-core/Makefile                   |   2 +-
 drivers/media/v4l2-core/v4l2-dev.c                 |  32 +++
 drivers/media/v4l2-core/v4l2-fh.c                  |   7 +
 drivers/media/v4l2-core/v4l2-metrics.c             | 115 +++++++++++
 include/media/v4l2-dev.h                           |   6 +
 include/media/v4l2-fh.h                            |   6 +
 include/media/v4l2-metrics.h                       | 128 ++++++++++++
 17 files changed, 804 insertions(+), 7 deletions(-)
---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20260610-v4l2-add-fdinfo-a790fceab329

Best regards,
--  
Detlev Casanova <detlev.casanova@collabora.com>


