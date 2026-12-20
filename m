Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC85606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HHuyLrdC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=FqHMYhls;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ku6+GY4C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EFkY+tIjnYYHjMheMwQYSuyMbNdP5gzjnEd7dPKPd7s=; b=HHuyLrdCEBCQPl
	dphao3rE/2ABDlUj1NLP8qtAGA0qEcsOJ3x8y+CSMVcXfS92F3a9paiGy3dAfpNz/YQs2QVzaESgP
	mRwaVwUjFVq11M27qOrYOmENrFx2Gz7fG0Ih1mJchu7gMPsWvFOgBDtd1WBBKCVAHFdUI3VFadMBc
	LwdRyUE4N6RYbn7iOKVMCfU0oKCUEu6SVdJAQ6G6r2cfCPVTFaOpJyQMt3ovlqFrWHV+VdIb8KBWE
	tOt5RbEND5B41T35VqPWuRjlnBCUhlaTtgTM72NWccmG7D98/C/BbPX+YH8zONLV4sf45Eh0UQmmk
	1vwU4kXcgCl2S9nFOHhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI5K-00000006LXp-0i3Q;
	Sun, 20 Dec 2026 14:40:26 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI52-00000006LOr-1WAu
	for linux-arm-kernel@bombadil.infradead.org;
	Sun, 20 Dec 2026 14:40:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=EFkY+tIjnYYHjMheMwQYSuyMbNdP5gzjnEd7dPKPd7s=; b=FqHMYhlsc3cQ7IvoVxtwqBgveo
	OZkayTxHGVKcWi9Tf5TpGI4UrpfBQmcZb2kj+CGwEqyRBFQMvE0TFSzPXo5MpvpxT4zqTTKuB+jLM
	5IJAVUXFuoqUqUUyp4uAQsxk2IAPqa0Sp8eOzBO7Q3aQhQgAIfuUHyWtxsJj5qQOkLADteOs/CQEe
	vhFN5L6w8CIf890m52JaPc7bMqC4bA2Mn/ovObArBwX03C2sKUIbJKkD7R3F6xCQPZ2ZxJg0dRpYd
	RFXZkvPzR7p6/tExhJAvcPFGFLNKENwr8FxkQYi8oVydimn29zu4S9XzPdmiUTx2uGfY9p6UOSTHx
	JKrCxvIw==;
Received: from mail-vk1-xa2a.google.com ([2607:f8b0:4864:20::a2a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4y-00000009snB-2DUz
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:40:06 +0000
Received: by mail-vk1-xa2a.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so943903e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777601; x=1798382401; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EFkY+tIjnYYHjMheMwQYSuyMbNdP5gzjnEd7dPKPd7s=;
        b=Ku6+GY4CvoNHxHifMRWBxeMnLQ37+cKBx7ji0dbeCgHUkwj7dxD3i91wsi7cEk75UZ
         OayktS1blEDHAFPwpDRTcPrrrbecbvVF7M3/gAnAL5aTiDwlQcvnQEsH3NvDWhveRhm0
         /3u4Adz93PlRuZ1WXDpAmgJgGTkqoURN/TnaHrczG2PuT7P2EzuyjRE1cfr77cuKhC+/
         0wsMjYQs7AHROV81e/DjmsK5Xnu/zFK9OJyVB5+C0yiE8HUZ2knMulNOjj6TATOmxReB
         fjNgMyA5pyqWkf9NesKX357NN8hPs45ecsAIbmx2M3L6BBY7tPI5M42k5IKuMEmqhE9w
         qy3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777601; x=1798382401;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EFkY+tIjnYYHjMheMwQYSuyMbNdP5gzjnEd7dPKPd7s=;
        b=26PZPNfW2XEFSDT6GccAEabV4mjbZqAiD1jV0CDaoXMpqYdqep0xfSLAXXVjVMMuIV
         yHPcHpMekW4+hIXMyPboGQXgGUkSy9OiGx48Ml0scpQKZ734QFTXQbalmv21nrCggGck
         b1pn6P6YbzQ9Ie0hSlFM1XHbdyAHgLBZkPCHVzgC5N81sPOgsKmVBzMOm60ULQOCbLNq
         KvdpKfFWlHdkYtNLyoD3+RTesdmLn/WTf1XW8q9slOJoxEtLZnDUwWc0BQ5Oy1D1ZfBK
         C5k4BNckT3yNVYm3hjQNR5r8Zo1k5X2h7yDLke4PU/ztEHnXCQq7e6bx1/MEopa0N9/x
         40SQ==
X-Forwarded-Encrypted: i=1; AL+hErEH2L6tC/Kv4CYqvQdPpcs0b6gSHwIZnB+wXFWxejIrA+vBMw7w/3Z2p8mw4tMokPHEqJm4ZOUjdH4/MYYbt7IG@lists.infradead.org
X-Gm-Message-State: AB4q+uHBNDjJjtoZ8+S0q9KX9QF4b67daJBbnDtPupV4ANxUwgO9ywp+
	ZvIcyr92A3MEIuaCkMbpTC3+MYg9OJAIVf8W4UeaCSycbR5tAO5251dh
X-Gm-Gg: AZFdTZeMZE8hnkPHsEC5tYQqf66jUeBsQhMan/wpTF6DrgavJjzkB+7sdVMoU1jPDCp
	NKdR5/g80TugsfsDJaeB9/KBe0/XHP3VArOLfxGug2LnDp8uOJcnoo7NdPrsMfmXy2qqyEm4CzY
	opp9CbsNlqkVGXVjhYca1C9t1lbHiSK9foYBvp/Rwqp4fY5CSZ8RRZnbBZXxo3+yYBbYpreku4B
	m91q7D+nY10teiJyP4s5PgzIiorx8aaxLD0E79Zg1oOXizNK9KPAtqBKJlsIBiucB4mAOb2H8aZ
	R5p7PVC6WbObprRDRdN8j8v7POE6UqIxIcLW0hvWEBym2RCoASbSQBzUWRHOse4o0NyLaxxBBO0
	lEEyziNcDS9xf9qnNM+nUWUqsGyn9fqJXsnscx/iE/LkOcNLVClccQCE7XTP6bDirnc26x9xyOf
	omjUGBroRSz1Fp8vABNquSKtHLMY0xluCPz/Iumb3xwPRNc/424x+bwOCWRRx5CspwCiGdRczrZ
	Dvm4Lc4EOxVmEMzuzB32PzhiBMD7OpQrvYZifOOO/dqgE4Todg8UhwWbCD1n1ijFtotedYPiiY+
	rGeWayG2/ZL6lOARXq8wBR+ebk7bUGgIwzgUMQUFwjY8t1HZYXmsqauE30kqWENmWZtclM9lyDX
	TywK896I4Y9IwRJ9hscvkJ2kljcLOEn/6eaxL/GjtcagZi0DOfoe8n/wXFkAxGB/+EzCc5TN5s/
	kG1lE9iYs4gLRia2uxtAhSpfWjhSWLwfktrkoclhfFgu4=
X-Received: by 2002:a05:6122:f1b:b0:5c9:66f7:2f23 with SMTP id 71dfb90a1353d-5f1d886e3e5mr1123440e0c.2.1797777600628;
        Sun, 20 Dec 2026 06:40:00 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:00 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 5/6] ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
Date: Sun, 20 Dec 2026 14:39:25 +0000
Message-ID: <20261220143926.15706-6-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_144004_913468_44232B27 
X-CRM114-Status: GOOD (  11.49  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In imx_src_init(), if of_iomap() fails and returns NULL,
WARN_ON(!src_base) only logs a warning and execution continues directly
into readl_relaxed(src_base + SRC_SCR), causing a NULL pointer
dereference.

Return early when of_iomap() fails, matching imx7_src_init().

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/src.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/src.c b/arch/arm/mach-imx/src.c
index e49525276..f8897f2d5 100644
--- a/arch/arm/mach-imx/src.c
+++ b/arch/arm/mach-imx/src.c
@@ -172,7 +172,8 @@ void __init imx_src_init(void)
 		return;
 	src_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!src_base);
+	if (WARN_ON(!src_base))
+		return;
 
 	/*
 	 * force warm reset sources to generate cold reset
-- 
2.43.0


