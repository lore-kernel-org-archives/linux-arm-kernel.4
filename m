Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D70560A261B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2z8sp0p;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kuch6DSc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4IxgUQ465QvRMc7wTtDBFeWoYo0JMrwOy1AqK4CsQy0=; b=y2z8sp0p+fhj2M
	O57DcE1hhZxuESP1EvZV1+ATyXH7YELFmIjPTJZ+7dIWjlxxs/aSH1fMx7zK+9wa5hLKkjV5CfTSl
	MsRdiM538xRxQCol4i71apf2v1mftoi5pA36N5SujAeNW9GdVFMKI9BTeg6Nj64GKx7RBYq6URO/0
	hsiIrowqLxD294TScPr+LQuO7nv1KWXmPS3NJ14N9dM8at3RYKAlodMJANGjtusJX4Itr3rECXwc4
	Vhl8TQSRRUTuGGciwPeZzzDFYlerG7AoRvVh76eXZTpxcqHdwJmUGJMG3YIzhqdFUE/ZpzEs2kptj
	2z+s7ut5mS65lND8+xug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69K-00000005cVH-2VWO;
	Mon, 30 Nov 2026 18:30:50 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY68s-00000005cHo-3939;
	Mon, 30 Nov 2026 18:30:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063420;
	bh=dlkwUqgBi458ermBi0GrZ+WcVQRpmXxk/I1hGIPKUYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kuch6DScsDKggBcXfhKgT++3OLztiOFgStYD98lpJMfVcuvWDcOYhNN2lWZ3MXmaa
	 EsEkqJ3jpgd2JhzSx28SsF4gdztu5KQpxglW1dqWekcnnEgoSvtZbM3B837ShExul5
	 JxcTU0ZY6XNMQA0GEpsY+aV9Ly/umVii3Oy7fLFYBse2GaQFQ0uVwDtjeEcE8K6F2Z
	 XcPofLnL/JPp5iEPxkiyLKPu3jSk7lrnNyF4RNIEc+qHYyNtnQVY4DgQt0wukjgRP3
	 kz1cTStlEZBVOd1gbb35EgqQSLB1N2TbJG5prtP8RWqobwp2EpHkaNKZiw/zFzl48V
	 trj72lvLlC42g==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EC57217E07C5;
	Mon, 30 Nov 2026 19:30:17 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Jeffy Chen <jeffy.chen@rock-chips.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Arun Iyengar <aiyengar1990@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/6] media: verisilicon: Fix MPEG-2 field pictures, 4K VP8 and the AV1 tile buffers
Date: Mon, 30 Nov 2026 13:29:24 -0500
Message-ID: <179606297704.348956.9345023149117291116.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-hantro-codec-fixes-v2-0-f44424df585b@gmail.com>
References: <20261112-hantro-codec-fixes-v2-0-f44424df585b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103027_902475_5175AADB 
X-CRM114-Status: GOOD (  12.41  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 12 Nov 2026 08:54:54 +0000, Arun Iyengar wrote:
> Fixes for the Hantro decoders on Rockchip SoCs, found while running
> conformance streams and v4l2-compliance on the RK3588.
> 
> Patches 1 and 2 make field-coded MPEG-2 decode on the G1 and VPU2: the
> driver refused V4L2_BUF_FLAG_M2M_HOLD_CAPTURE_BUF for MPEG-2, so the
> second field of a frame could not land in the same CAPTURE buffer as the
> first one, and once it can, the second field was identified with
> top_field_first, which is always 0 in field pictures, so it predicted
> from the wrong field. None of the field-picture streams of the ISO/IEC
> 13818-4 main-profile suite decoded before; they decode now.
> 
> [...]

Applied, thanks!

[1/6] media: verisilicon: Support holding the CAPTURE buffer for MPEG-2
      commit: 19fb51bd28ef03d5d5b6b454ea31a1acd7198798
[2/6] media: verisilicon: Find the second MPEG-2 field without top_field_first
      commit: f52079d7fc874b2f3196e2782ded1d317af441da
[3/6] media: verisilicon: Don't offer VP8 above 1080p on the Rockchip VDPU2
      commit: fb493e19437862fa4785b3d608043ee33ead0acb
[4/6] media: verisilicon: Check every VPU981 AV1 tile column buffer before reusing them
      commit: 5bc5e79edcc44e41fc5789ce16693adeaaad8071
[5/6] media: verisilicon: Reject AV1 frames without tiles
      commit: ac8208eaddf3e8adb27149e84d2385c811a49079
[6/6] media: verisilicon: Reject AV1 frames larger than the CAPTURE format
      commit: 7930c2bd7f1365272d978e854a927afb43e9a47d

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

