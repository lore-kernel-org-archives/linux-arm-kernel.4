Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2596606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 05:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AeYAeYdn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtHTUDY0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E9zdtEtEVWw2v3oRtX3qK+RhGuLJTKbwmEXag3vfeTM=; b=AeYAeYdn/n7NCC
	ud8NYcXxSjs4Dx5u4mnQhSio26RGeVJLfNrL0OZu8aWc+AKXWgFDUrR19xO5YuQNTqqIq7gYwlWTA
	v5AuiHUPZHHhmuoqi4bWxw9PMALIPxCZX3VaZtjEffbMot50fFMsQ3oohIcAzPwo4Y8d/1/HcyrEi
	2YdcVq9GdhkCVufWMpZvtV1FnJvBGmu7C4zsQ9fYZin1sVc9EFyEPZRLemBTMp3/icExJ9pjL3+Au
	A8Kbj6HvLupFuYGLqazoP/Gk+BeyDEVviEz5lJjbxfdbJBewbfWE9ep1AEIUMABcDiTtMU/IBCt9G
	9NYbbk/YsToBOo5zDMcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj95D-00000006vKB-2Nsi;
	Thu, 31 Dec 2026 05:52:15 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj95A-00000006vIz-2bcE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 05:52:13 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so3562725b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 21:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696332; x=1799301132; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9zdtEtEVWw2v3oRtX3qK+RhGuLJTKbwmEXag3vfeTM=;
        b=AtHTUDY0UJJ4Pk9G6mIzz7EkbVlBjxPmYXraQbFkl8PNdQxpnuwzKVXqWpKLZzvT97
         E9w6b7sDpPbJPGAOq7JkSx2rB0Rrr9f5n0m+1Gn+iEZxtgpoEEZCkvjQs6AV879xmJUq
         VTl3deoQjyQsw9/gXqgZFSo0pWZh0dZRhwjZxTO5/Qv9bl3sw/eTJ1ZjVQ2LImAqjP11
         P9DhviQKZCfDc7aqxznAkNdq+/cBuOZu4s4uTVhMbqG5pCtQX5EOJv/Ux07wb9iQ/wUZ
         S/VJQeq2x5+T+4WpMiIvcnIMyNt3kzjnij2ieZtw0s/sOb2tjjwDycfAV/1jAHeJ5odt
         xQNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696332; x=1799301132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E9zdtEtEVWw2v3oRtX3qK+RhGuLJTKbwmEXag3vfeTM=;
        b=Ku1aS8tCrOxTQQvA43+bc4JCSqIEyVB9rNCO7+lbdU07wlOewItD0ATbTukTPBh1hI
         LVmUYBs340Dx/heLO1WrGi8+v/MO8Br9KXzJa2oXfYreF2slzXhcJPIVaJvdabZoUWze
         RcscMDtSRoQoh7nkzSUScXyFeqH6ZcIbxLDX7FVA6n1NkJ9cFdR5gBhV+ttvkIQDWy30
         dUCkxpzxDLwUO85eb6pr0mCyEQ6n5dQn7edBA7jaw4x1ArxBfclmN6j7cNdfSPumecCD
         g0/3mI/DZfYOx9DAeAeqTm7klhJNYp4AWZ0PM8nGSTfwVTxjqsAwdcck0pNb/bDmzA3P
         GG1Q==
X-Forwarded-Encrypted: i=1; AL+hErGetQAbRUeP7j2BP0R6GlbGQ1CiM1FORg/64jvNXUzzUDNjo0AlCFQecFUOi6bfGcwCiJ58GKtaOfNX+Zf/If5g@lists.infradead.org
X-Gm-Message-State: AB4q+uEiJBE94Q9SMhtV8oj3LBMrRNnubpJpq/Qow4HwKmeY9npelEz4
	MraX2snh9lLryL8VntyCaWDvpw298D0VIjGDtLSCfU8GHarrtjhk9dW+
X-Gm-Gg: AZFdTZdPMlXlW6/T46SJOjr2SGaKYdciZkOasE0Zfb3Wl8g9SunFUtESzM9yj6Z9RCE
	oiieA/9/QH6mUfMbSCMegrjAha0t50V4ajHNj802MKJA6GyDKLTqrheNR/WYh/Wf2II/kMik+L2
	fg2w+c7NUaoEkTtp0+ZLpBHQdG+dQ8zZl33H49jiCAMDCxdFYa0zmH8AGtnIRAP9MuNhgOJrAfQ
	CjqlTeq2vpKtyCaAa09/Ma1nTo1MZreJSnaoJm6BTPotCcaI14mvn2+ofzFSN93/0nWyg7J33ta
	MwC4qPOaCVOMC8f0GgCoEy0zYxo4MyvqLsfnXF6xHPqnPOtwgpLh2zu9y6bdOIzAI0+jdHlZDcM
	b0xYPm53QCi6D8ENtC8P1TTqi8sP11QoYFwqu0c4WD73qUbLqDR904LjfV0ytI0+sdSrlloMsTS
	kh3FnQ6uPlX2noZNZA7Jopos5g9/xZgSoeRF6spHftC75UX4upm/sBQRyG03cxVUvroBvFfTv3A
	mjRiCc0iyL4ErUWYMRbStU/4OR2n3nd/Cvf3ml2vZWzCzfqrifXAypEj81szKplxdva8rEqf+CW
	44b5Odxn/SyvdF1xcR/xkCAOqGLFLzDlYTc=
X-Received: by 2002:a17:90b:3b52:b0:3b9:ba67:f476 with SMTP id 98e67ed59e1d1-3bbbb7d39ecmr20553832a91.37.1798696331642;
        Wed, 30 Dec 2026 21:52:11 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm60088254a91.10.2026.12.30.21.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:10 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org
Subject: Re: [PATCH] usb: gadget: aspeed-vhub: free IRQ and disable clock outside spinlock on remove
Date: Thu, 31 Dec 2026 13:52:04 +0800
Message-ID: <20261231055204.2176875-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293162@kernel.org>
References: <20261230175210.1827302-1-0xbeac@gmail.com> <sashiko-outbox-293162@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_215212_658650_80BA4D64 
X-CRM114-Status: UNSURE (   7.38  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for the review. The finding is valid:

> - [Medium] usb: aspeed-vhub: unclocked MMIO writes in ast_vhub_remove()
>   on probe rollback

Agreed. Calling ast_vhub_remove() when devm_clk_get(),
clk_prepare_enable(), devm_reset_control_get_optional_shared(), or
reset_control_deassert() fails would access vHub MMIO registers while
the clock is gated or the block is held in reset (and could also pass an
ERR_PTR or an unbalanced clock/reset handle into clk_disable_unprepare()
or reset_control_assert()).

In v2, I will handle those early clock, reset, IRQ, and EP0 DMA setup
failures directly in ast_vhub_probe() without calling ast_vhub_remove(),
and also switch devm_request_irq()/devm_free_irq() to plain
request_irq()/free_irq() since every subsequent exit path frees the IRQ
explicitly.

Thanks,
Yuansheng

