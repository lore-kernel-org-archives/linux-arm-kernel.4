Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24ECB606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 16:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zLq3OMPI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4oA6jJRFz9oTx5qIFpMysbWEsokpy6ILzqGNtmFxObU=; b=zLq3OMPIQD5plHwxbV/A1fIwSt
	5rtpHWNEZbBq7VsG+1b9Pdes6snGZzjeY4u6qxFuKRBO3DizM3wKFevSB334zZrSxPEVQ1M4mELCa
	3+xiOHveybxS1K0CAmEGUVmGY89wUhn0fjB8V9cmjPuLzXRUg7z8QgL83HgZasBK0a7tEXYykWVmX
	kvb1uH8jmM3sog73VxZgB9w9qDVBG2Vmy7qb4mVy8WZjC8n+TUnQES73AKFnmok4hoBdM15P36oab
	j09ocfjVYuI5CySofY0Z2Y+IEWJFBc2xbmNkeJbElYQwoREybdmew5V05DtmDcKMcb4lN22mQLStF
	RJHkLxPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPWS-00000003HRG-3wwn;
	Sat, 12 Dec 2026 16:00:32 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPWP-00000003HNh-2h4d;
	Sat, 12 Dec 2026 16:00:32 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNvE-000000005KZ-1OAy;
	Sat, 12 Dec 2026 16:00:16 +0000
Date: Sat, 12 Dec 2026 16:00:13 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Bryan O'Donoghue <bod@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Gerald Loacker <gerald.loacker@wolfvision.net>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Cc: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH v2 0/6] media: rockchip: rkcif: recover from a lost MIPI line
Message-ID: <cover.1797085955.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_080029_733401_9EE6D940 
X-CRM114-Status: GOOD (  17.83  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VICAP MIPI DMA ends a frame after the configured number of lines
and the sensor frame start does not reset that count. A line dropped on
the CSI-2 link therefore leaves every later buffer composed of the tail
of one frame and the head of the next, with the Bayer phase flipped
when the offset is odd, until the capture is restarted. This was seen
on an RV1126 (same VICAP MIPI block as the RK3568) with an IMX415 after
a night of streaming, and it can be provoked at will by shortening the
D-PHY settle time for a second.

The series makes the capture notice the slip and recover, and makes
the two blocks involved report what they see:

- patch 1 makes a stream stop wait for the capture before it stops the
  source, and replaces the subdev state mutex taken on the stop path,
  which the interrupt handler calls, with a spinlock around the shared
  interrupt registers;
- patch 2 writes the interrupt enable register from the sources the
  streams use, as it comes out of reset with all 27 sources enabled;
- patch 3 enables and counts the VICAP error interrupts in debugfs;
- patch 4 reads the line counter at every frame start and restarts the
  stream through the existing stop and start paths once two frames in
  a row show an offset, as the runtime suspend in between is what
  resets the counter;
- patch 5 programs the DMA write priority the vendor driver uses;
- patch 6 lets the Synopsys CSI-2 receiver request its err1 and err2
  interrupts and count the error classes in debugfs.

Tested on an RV1126 board (vendor DT, rkcif and dw-mipi-csi2rx with
local RV1126 compatibles) with the fault injection described in patch
4; the RK3568 and RK3588 register layouts for the error bits and the
line counter come from the vendor kernel and are untested here, and the
RK3576 keeps its current behaviour for the new parts. Alex Mihaylov
reported that the v1 stop path fix resolves the stop deadlock he hit on
an RK3568 [1].

The patches were written with an LLM coding assistant (Claude Code)
working under my direction, from the prompts "find out why the picture
shifts after a night of streaming and fix it" and, for this version,
"address the review comments as the reviewers suggested". It traced the
faults on the board with a debug module and register dumps, wrote the
code and the commit messages and built and tested the changes; I
reviewed all of them.

Changes since v1:
- patch 1 (v1 2/6): moved to the front; the stream stop disables the
  source after the capture has stopped (Mehdi); scoped_guard() and the
  lock renamed to irq_reg_lock (Michael)
- patch 2 (v1 1/6): the enable register is written from the streams'
  mask at stream start and stop instead of being masked after reset and
  resume (Michael); rkcif_runtime_suspend() is no longer touched
- patches 3 to 6: rebased onto the RK3576 support, the GREY/Y10 formats
  and the D-PHY testclr fix; the RK3576 has no error table, no line
  counter and keeps its MIPI control value

v1: https://lore.kernel.org/linux-media/cover.1793702189.git.daniel@makrotopia.org/

[1] https://lore.kernel.org/linux-media/72ed4979-2f8a-41f6-846d-496a6f577ed2@rambler.ru/

Daniel Golle (6):
  media: rockchip: rkcif: fix the MIPI stop path
  media: rockchip: rkcif: write the MIPI interrupt enable mask
  media: rockchip: rkcif: count the MIPI capture errors
  media: rockchip: rkcif: restart the MIPI DMA when it slips
  media: rockchip: rkcif: raise the MIPI DMA write priority
  media: synopsys: csi2rx: handle the error interrupts

 .../rockchip/rkcif/rkcif-capture-mipi.c       | 217 +++++++++++++++---
 .../platform/rockchip/rkcif/rkcif-common.h    |  25 ++
 .../media/platform/rockchip/rkcif/rkcif-dev.c |   5 +
 .../platform/rockchip/rkcif/rkcif-regs.h      |   2 +
 .../platform/rockchip/rkcif/rkcif-stream.c    |  70 +++++-
 .../platform/rockchip/rkcif/rkcif-stream.h    |   2 +
 .../media/platform/synopsys/dw-mipi-csi2rx.c  | 122 +++++++++-
 7 files changed, 401 insertions(+), 42 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

