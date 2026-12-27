Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8B3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 21:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zJIJIqrW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgyknlOa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lDLCRDWYbZx3EEy9RAvdRCRjW0jWoWpVsqxH9lFbOro=; b=zJIJIqrW9PtRLr
	KxMKBvxcFrIhIX/3TG+K6JCavs6gOagrcki56eLHqwk/JU4W7DZBS3hILtuLReJSjRULC5vFdRxrl
	ffDAhhTdz84Aq2mK/ntSADrF4QQq5tamZ1xo+DNv9NLJhMlMLkTzjDfkvB4Ikr0vr3W74VeH51CbZ
	XQ7B/YFGfwn9ie8ny1tcKURgVwAm6yLTwNXlw5tlpeFZbckF+T6HLPZxvkBwlwMOpQAyxShGJ/qMK
	rjPFLTh6EFoxqxfWxf66vJwSFy2KUuaEKHGWCrVssbVeG74wxkDxqbEwhKBJa3BRd8HtfsGJkv7xL
	SgvnJ7Wr+siNQs9B7S0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhw5A-00000001KXk-0IzD;
	Sun, 27 Dec 2026 21:47:12 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhw57-00000001KXO-2yiI
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 21:47:11 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so34510275e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 13:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408027; x=1799012827; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lDLCRDWYbZx3EEy9RAvdRCRjW0jWoWpVsqxH9lFbOro=;
        b=SgyknlOaqrU+SGqXD6AlIexV6XfjQRBceSXmmLk4SW07ttEFG8W/7IiSMSS7sWewTU
         gasHdzyoqcor+RHbDcfv0K+hrjK0krvSjFF2/WwYnEbTbQmBjswvXmZZllsrjiVC4F1U
         ctrUWdJ/fYiLvQsHQQjcfH0hCEwl/fehctMFDm2KBJD5RfHXIwU4ZYxIfnowHpr1MCpn
         0JzuChOyftIakqZuw1xKr8Zx/1o5Yl/8Ed9bGSL2gbB9rX6pbjjoiwPSjfUy5GGh3YdG
         tREn32qCMsvlu0OySCATE5mBIinwhb08fsPJ+YiLmsyFsUTgRfaxgE272/H8VCEjZzTy
         lOyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408027; x=1799012827;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lDLCRDWYbZx3EEy9RAvdRCRjW0jWoWpVsqxH9lFbOro=;
        b=N4QmumN3zirEhAW+DX8Dk2wOGQaOsNQC09zM5nPxVxjdE43Bm5itUqWDHjAF0mp6GT
         72MSaEyVMV2KlsJNwvSO6Gak/ECmP4dyZZ4ftj2nPvyUbaL7O2+QkMsejPdhghwoTdmo
         EpFgkUPcnN8IulIqE2ZmUWm5lW8uXz5ugl6NXIIcl1pFTwkjq6Y6XYwSYU+8btC6Gkxn
         KmnSdNHftjPdY/kBcO9XdLF+A4GoIUCrWEL8PFUqmYY1jQmurbHKgckhICi8bN9C6Jy4
         CCa5hCBdDaijA4cg1pjENte56vXOoJuNosc8juM61joptd2wMmMMOb35pQOziOB8K8Bp
         INKA==
X-Forwarded-Encrypted: i=1; AL+hErFF2nFsHoLwonZWX5aWd6ABEqalWqTuhswKafDkly1PW84dLA3jVPCNTp9SmvvTtDIIoFiqGgWe+iDd8H1CafBX@lists.infradead.org
X-Gm-Message-State: AB4q+uFeP1ehKfCKTPx5jHblfphZOup500AcD7CUOU3QEom8LwQyjrUS
	SjgTmtPQjamAahkOZPTVS3/54LSpJ5XSkCWcoXG8yb1TcAS2EpKMXUi3
X-Gm-Gg: AZFdTZcyq80iLHpEAbHmAcANS8J0aRCZq638SpE28qU+5JyHiq7oP3p3Ee0XP+k9Ta+
	xCk6TzYqWNntgEt3fcYHKl6l90dZweQOEYj2ohMUq+MMztJFtG4+luT9fTptEvmjZR+RmICzNUA
	FNo+9MFhIgx34uk4QngquZFyVbqT8xZbWAx9JhsI8n0xPg4fPwJuphgB3A9nlsyMFE0+7vj9ysw
	4cUJ/YWtM2Sca7icmCxAHfnwYpBVeB3iZ3ZjWcmU9b7s9azrb2ZpyqZE7B7lwhWuQSo2I6Wztij
	xYG7CHTIfC1pATsFSuADq6qHUQLZIoin+/xNEe3zb4Kl67WfeH1aiNkhyHYwUlDSxNyx+zZLfzG
	C4slvHffrqJB8GpVCsOrXmGKSjiEawyytJ/lv1tOLoP8rdjKD4LeIPAIOPgJe4epNvlVqRfgppT
	8zOZTZhdJAleOwlObDVIYHVkNENfmjrpoNXt3A/Y2cvNMQnM+Dt2ELWgH4sYx7ydDd0FFAvXUim
	YIYumI1yWMaLAa8CJE/SUFHea9KkBeQRvzkLnQo93az4S/te/wMek82EurmTSBYZcVinVkpN7yP
	xSVlFF5JmjoeDD77oZ+hurV32vk4SjIf9CVncv0bgDYTzm1GF0/JeqjJqn/x4kArbhHfF2P+xMf
	3zWnErWTmVwdilfWySqHxAY5gGLgxErk6Zm7DWPmd1XcEH4/JXofArj7Wqpp/VxnfMBE27aS6/L
	pBwkxa8JwJ+O/9aqzyAiLXq9CXxXJz55OXfyaAOdoAEe4EGIy2wfSeXOsfyhQmeEptAXkMhTuF5
	g==
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id 5b1f17b1804b1-4bf341a0169mr37639505e9.28.1798408027143;
        Sun, 27 Dec 2026 13:47:07 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm454854855e9.2.2026.12.27.13.47.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 13:47:06 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: allow big-endian kernels to be linked with LLD
Date: Sun, 27 Dec 2026 22:47:05 +0100
Message-ID: <20261227214705.1537-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227193039.GA885922@ax162>
References: <20261226182336.25194-1-pepe.schlehofer@gmail.com> <20261227193039.GA885922@ax162>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_134709_865054_9D08B8BB 
X-CRM114-Status: GOOD (  14.24  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nathan,

On Sun, Dec 27, 2026 at 12:30:39PM -0700, Nathan Chancellor wrote:
> I don't think there is a point in taking this patch now that this symbol
> is deprecated and made not selectable with the dependency on BROKEN
> added by commit fe91e4e9da70 ("ARM: mark CPU_ENDIAN_BE8 as deprecated")
> in 7.3.

It is deprecated, but still selectable on ARMv5. The dependency is
ARCH_MULTI_V5 || BROKEN, and ixp4xx_defconfig explicitly enables
big-endian. The patch leaves BE8 behind BROKEN.

I checked that defconfig on a79543c10b20 with Clang 23.1.8. With GNU ld
it stays big-endian, while with ld.lld it silently switches to
little-endian. With the patch it stays big-endian with both.

IXP4xx can also run little-endian since commit 2262f02ac2aa ("ARM:
ixp4xx: Relax endianness"), but OpenWrt still uses it in big-endian
mode. So I think the patch makes sense as long as BE32 is supported.

Thanks,
Josef

