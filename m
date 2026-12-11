Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76EF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 02:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O3v9JahI;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=kSheGtT6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=R1xuUKu6KPXL15g7vwkoiwRNyYhPuLouLwkh9xljUuw=; b=O3v9JahImWU1OvhpRIPp3iuedz
	Hg0UzwT4qbQtMGY5Q9iRtXSnBjJMZ5B12NUly9Y3iTJh77WS8sERYEp9fuMwtYi2qFMOArDojkduk
	86cRKKC4DmXV3mn1EcpguYsrDE7VzPeCbibPXsOPxPJrAX+WAbGtSEfy8RW0fW3UnbOkEtd6SdHYG
	HV65oEf5oq8oCYQHRsBi5CMT0RpoYm7VIrWXbkfPhjw+3l57g+lAtrqi9qDFcINVg/5+20ImXSg/l
	bQrfB1ET6z67zkbYtHo8wh/KC1Zbit+ua382/bwTTwUkwpQCH2BIOk/CVRWAUyE6WSHk435uul/iq
	vtdoIGnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqTl-0000000H6nc-2nkC;
	Fri, 11 Dec 2026 02:35:25 +0000
Received: from m16.mail.126.com ([117.135.210.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqTg-0000000H6lA-1DTN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 02:35:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=R1
	xuUKu6KPXL15g7vwkoiwRNyYhPuLouLwkh9xljUuw=; b=kSheGtT6IrjsmQEOM5
	pFkrHYb/lz7QknNtU/PYXdPTci85s4XfOeVPAq1Fi1lbAuW36VOsyuzCIsT2OalB
	5dva38ogKiWF2Zs9HBN6wE4B2HM2ABZX5VLk1ZyMGOnGanIr3dmio9x4qOnG6neP
	FPFP3EcwORSL44wKDXhhOMc4w=
Received: from jrlc.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3n4BLYRtrmuIaFA--.53989S2;
	Fri, 11 Dec 2026 10:34:51 +0800 (CST)
From: XueBing Chen <chenxb_99091@126.com>
To: Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	XueBing Chen <chenxb_99091@126.com>
Subject: [PATCH 0/1] pinctrl: single: Preallocate the context save buffer
Date: Thu, 10 Dec 2026 21:34:50 -0500
Message-Id: <20261211023451.188805-1-chenxb_99091@126.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3n4BLYRtrmuIaFA--.53989S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJ_-mUUUUU
X-CM-SenderInfo: hfkh05lebzmiizr6ij2wof0z/xtbBlAsM0WsbYUsvXQAA3q
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_183520_719422_DDC99EF5 
X-CRM114-Status: UNSURE (   4.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move allocation of the context save buffer to probe for controllers
that lose register state during suspend. The buffer size is known at
probe, so the driver can allocate it with GFP_KERNEL and avoid a
GFP_ATOMIC allocation in suspend_noirq. If allocation fails, probe
returns -ENOMEM.

The patch passes checkpatch.pl. Hardware suspend/resume testing has
not been performed.

XueBing Chen (1):
  pinctrl: single: Allocate context at probe time

 drivers/pinctrl/pinctrl-single.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)


