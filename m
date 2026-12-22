Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2148A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KvSzbXSS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GB17OFeF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=K472DACk6MKDiGsc+ZsQSHwf1mA/zeRoFF2rEVXhznk=; b=KvSzbXSSfCRV9ZyfI4qg4y4k2+
	iZBGkulEVqko4gjzXHaDhaCpTojzjZEOEzFqJNLZRQdb8wSsk+14ZB/28JxKO8YNWERDHyKnILt6W
	HN57NbndW63qbWG6ZcSlq9h1SdzbvHclh39XF87WSAon4Vtj079XB/cJy3+7zYucogGbVkc4nghD0
	0fDnHheBxDMrbwWR20Q8elEi3tptMgKv4ojHQnlzjodN8bmeomf/5rqPHNceuZdy0OtzdkX3YSOnq
	1lTkuUxMB7iyVtTQSdiaYxsvXBl2jT8p+jnKkxcqo83zVqLwE3Xc2BNw9uTqROiLV0fzU5LqWzCy5
	svpMZkag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxYZ-0000000ASSB-00Sc;
	Tue, 22 Dec 2026 10:57:23 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxYQ-0000000ASMD-238K
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:57:18 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so334264f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937031; x=1798541831; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K472DACk6MKDiGsc+ZsQSHwf1mA/zeRoFF2rEVXhznk=;
        b=GB17OFeFEswtQK145jBpCg020J9wavqUYbzzZW7+gwQ4tp3yepwoQcHK1MeD23RzRT
         aedwr9iYVV2tV39jUp4kZuAApIxOqDuCVqIYwOXF14Ye4KDVVB0v19aAVZtj1pu2658u
         kZajj4qhQw+W6IAYOT5bk297tiBUPze9GgkLuNEjXtky3JQWvWkJ2y4iFKVTTvV1aVdW
         m7jhlYdM55aNGpU/MK/H5cNzfcZmcmxO8sIaY/jgFYsq/kSsV+3pTBRq3RDiPXUfv1q7
         YOaOiSsHvpz+zsUzyR4ghDPud6dIy776FaZ3j/JfpM+gIexOSAd3cI0/NeHylUkrWIkA
         snjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937031; x=1798541831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K472DACk6MKDiGsc+ZsQSHwf1mA/zeRoFF2rEVXhznk=;
        b=lLai5CA16HDzm3Isq3en4ElvJF6GB40hZwXyfVRV64C+7FGqnRDE+uTTWuJgSOPj2M
         Bx/HkuaAJ8lbXtQ4SjRm0ZO3wshW+4CMXTC32urOGO2rF5seOX+/+42ica3ysBgRcCk9
         OTxTR+Xrihfv64+bDK7LimNe/EFpi4aCKxvnVYuFvl6o0G5w0vkjVjGGHTWTjv3U5y0Z
         nUN4UU6RTymWEZoeBLCPHPuWwBlCXvjguMnKJKR0KfiaDEvy7c6jVOf2K0OXs4z+LNqf
         0WD7jm+aU1CrMv7jHQdNroVdpcFBX0RGKHRwnKAkqcqmiMr0WwYX6QMRneNn33qDz7fT
         JUTA==
X-Forwarded-Encrypted: i=1; AL+hErGdjj79mps+oo0UaCRB5U7r6pXuvCts7FsPKwXXLTApyj/jLUAoiTCO360vPGs9LyjGH9fcNlwPOS2/Y6SyquiN@lists.infradead.org
X-Gm-Message-State: AB4q+uHJuz47fktWjLy5DS/5McAs0tCrl8mRhLsCiG4EIEKMGJJo/bkX
	Ws6+RtirM9u205mvYR2wUJwpAGLuQJ/KGM8Zcbh7RWSPdhPB+hYgEOgl
X-Gm-Gg: AZFdTZcRFCmo1b6B/yZM29sBGEOXaLnbsdyuHdpqcD5QjUTO+TtwqE6F7rEq4IJ8tku
	TxrgeaPhKhMwKneDgci4aLP7XOCYCriG6T4gqAiV8Na/mWcPBK0ylIslPPu+Cc10WP1o7cTsxk8
	IbTy3xwpuGEgw7FZRaQ9/EXfnrGtmn5WsWZyzl1Tu3aoZaIxd71RWB6QJPPubi5HSCt2iegyjqP
	Y5Xxi+kVKHZarJmHRQhQQRNkWu6ZnzNYQ/AC4n0hwbptI9+qKYb/8KBPThssxwHEM2hPMEoVFjk
	SBN/uM1WCI8zatKuL3OYhlcl+Gxu1wqlwUZfpmh6qTws5NHwDHoMB5o4A7V3kUXOtAObtwQ6b0J
	O0nsq3RABMu0B0hf86hETqmqF6/y6vXFumL83wm7jWV88NMhcRV+Dk7XaZT16OkDZbRl9kBXYLg
	OIy52pDlXC+h7CvXeDb2fYqwtO8jHVqWWYWV0y8yccatGHf+vONoNESN1vxIHbKKpgh6s1NtlmJ
	hBgN2J2/yf6sfVehgQoSIzYE1xBdu1hdrST9BBU4QKkBfr+9tsbZEPtEAq9Yk/8s0KhTsXdSDXl
	E8WawqMMea772s7nDmbTBtsYO7fdUfU6X0jOekQav+LmUju0g85gYgW1+QzS0aNvFhlDG+Fm
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id ffacd0b85a97d-4effe7bd1fbmr2829625f8f.40.1797937030794;
        Tue, 22 Dec 2026 02:57:10 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm5443184f8f.47.2026.12.22.02.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:57:10 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v4 0/2] can: sun4i_can: add system suspend and resume
Date: Tue, 22 Dec 2026 11:57:06 +0100
Message-ID: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025714_598779_4CEC8394 
X-CRM114-Status: GOOD (  11.44  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The sun4i_can driver has no PM callbacks. This series adds system
suspend and resume.

Patch 1 exports can_flush_echo_skb(). The driver uses it to drop the
frame still waiting in its TX buffer, and to count it.

Patch 2 adds the callbacks.

Changes v3 -> v4:
- patch 1: add the kernel-doc of can_flush_echo_skb()
- patch 2: start the controller again on resume, also after a bus-off,
  as the other CAN drivers do
- patch 2: gate the clock and assert the reset during the sleep
- patch 2: abort a pending TX request before reset mode
- patch 2: enable the IRQ after the device is attached

Changes v2 -> v3:
- patch 2: keep the clock on during the sleep, and only pulse the reset
- patch 2: keep the queue stopped when the controller doesn't run after
  resume
- patch 2: re-arm the bus-off restart after the device is attached

Changes v1 -> v2:
- new patch 1: export can_flush_echo_skb() [Marc Kleine-Budde]
- patch 2: fix the races found by the Sashiko review
- patch 2: keep the bus-off state across a suspend

Angelo Compagnucci (2):
  can: dev: export can_flush_echo_skb()
  can: sun4i_can: add system suspend and resume

 drivers/net/can/dev/skb.c   | 14 ++++++
 drivers/net/can/sun4i_can.c | 86 +++++++++++++++++++++++++++++++++++++
 2 files changed, 100 insertions(+)

-- 
2.53.0


