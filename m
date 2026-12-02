Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6C2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 03:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b7ubB6Au;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoQCRHbv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DLYx7rGHmyEsCYY5jpU9VWg0J4bMqeL9TApM+GNYiBo=; b=b7ubB6Auyf/4HU
	XVsfgvbp/SgGZUmGCZZbNoqtjaMHm+yOrIKod4wXuY6SvqZ6bGFvFT69GEXiXUmMyHuXH3hE+ov/y
	uAnvJ0MoR/rmojB3W15CI/hWOUG26R3g95sdt2igI10MePxmLbeImLGma2Cj4OFS5XQ3NY3HfiAxE
	K87rXWKn0AHwydfkMsxXPzNGCoijK0cLJvYYaUe5Sazd9zSLnSpWPhorncaBLzZvK/d9PtuKPvE3y
	5JFmOBSTBA+4YLAIdFHKgQSDWHpffgCJd+laVy2VX5LAlCEUx7w+XTQ5uRkxOQfjsrWkiXCo93Juh
	Log11i4oUlL3hf6bWjPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYagf-0000000A3VF-2sUl;
	Wed, 02 Dec 2026 03:07:17 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYagb-0000000A3Ul-2gZ9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 03:07:16 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8a070781f63so5986983b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 19:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180832; x=1796785632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DLYx7rGHmyEsCYY5jpU9VWg0J4bMqeL9TApM+GNYiBo=;
        b=OoQCRHbvmH6bagxzgT2ZNrdCVRYCuxTI/9IMkiZGrI6Fle6OwHAvepHz4NY4ap+BN6
         Eh2T3q8C9y+ns5vAzW6eX0ABioBOmDFhH18TXFC5/F9jxuetbzwOIFZeBo063WKEtklR
         tDCD1vnxRqRI/DClBFkC7J6xdzJETotDNGSwDQI/f6f6r8bt2F6XmkhkYD006ZHQP3YO
         DDpMRAI0o+zGadOOczlQAmXkbTi0OhZb5p2l+4j/KQKWdTqFWTLzPVjz2i1Ufx/indFS
         OyGwXah5NfPWe02hXyJRYsr+4dhwiURzblrzCBPRejT5EXdkp2h6k2a2BcCe3/VWdRJu
         F3Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180832; x=1796785632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DLYx7rGHmyEsCYY5jpU9VWg0J4bMqeL9TApM+GNYiBo=;
        b=OqzjMhsfnO05b4MPc/b1VAgpQ/iWW7qmDo064qgbhPARdUuMgRQbmwpcYjzaivVKjd
         0o3YxJTMMmp+NI26bP0cGsBKPqgnWqjVWCLsjGPWsqLURT3KbroTkdp0Gz1UuhWgfREs
         w8ePGu4bvpPBJRVEd0+HFlsCHlBcLXeOMt3sIlnYeZfjI9Pj4860ts5F+C8wD7Vag9x1
         o6QFJbbzVWM0K2Mr4VH27HAjvvhQpM27pmuLEfY4qLmw684LeHp4al2vhGJkkkMxJpAW
         lyl62VsXGAT326GcxGtsNJefOdhzuLnOcmsapyFAvhzUDsa0WUR9cBKWr6O/vLQeNEv+
         MC/w==
X-Gm-Message-State: APuU4Z+FX/lkmWW9lNnMK7DGWfXUyaF7fyuxb4OTioehDWwRdBMpg4Tq
	ZMawoy5ozGz099pBwZv4Sbex9J7w9pTDBT1/nLOBvy6rg1pog7jkxHaIL4QZ3L8G
X-Gm-Gg: AZFdTZeC8/pINpIP2eOudrO9p2aedgeJKXFtru1qjF//XL3Q77LjTPsFJ+a1/Z/m5xS
	67D92bEXDuIS9F0e7eg9KNePodFpPcp6fufBJ42BGaA4Tr0UNM83azGWPhOiCTMluLVtocAnt/7
	j6C4bTweOkJaipJovvruoRJbuUV7bYB+ZzoN4eWx3sCBIPk2Rhn1dx5fmDGTMh/cBTNB/KpdTzm
	3v8tW9Nvy7crxk5jsPi8LKyBLLncN9O2w20mQe6dE7Msvjm92HJo26Kd32LowyyaFlhbVmXQsUE
	Or0XefsG4PaIoRo2qEGZ+wvFJNS7Xk8eaZtVJYlZlIwcMz6kaW37szVjoq4i9VGzq29sAccgdDI
	/dJTvabGyJjlEj0NSvPz3e0IC9rAW/lGMOHqF0TtIxzua2i0BlpEtUVRNUND4kggcb+e+Ql39Er
	NynTtg7FKC3M56y3owY/3SbfQIYDqCdO8NfHlfBFzoRst4GdzCid1Ke4AmQRRvgLtf2IOFdJZe6
	AtRwUYXUrXcuvgpd+MfYKfM1koPNIOzRYn48TQE+0KvBxxCrdcILLuMhy1+f0lfph2jKRFRmP5p
	rComwDPDwiyhtyu8xp3xr+sZXZjOKB82Rw==
X-Received: by 2002:a05:6a21:170f:b0:400:6376:2c04 with SMTP id adf61e73a8af0-4014ae81e7dmr43806674637.20.1796180832076;
        Tue, 01 Dec 2026 19:07:12 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce103a1ce7asm1197999a12.0.2026.12.01.19.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:07:11 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ping Li <leeonion.muyu@gmail.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>
Subject: Re: [PATCH v3 00/44] arm64: Add support for FEAT_NMI
Date: Wed,  2 Dec 2026 11:07:05 +0800
Message-Id: <20261202030705.702947-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130155506.118408-1-vladimir.murzin@arm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_190713_678272_CB595C00 
X-CRM114-Status: UNSURE (   9.41  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Before FEAT_NMI arrives, dropping pseudo-NMI in favour of SDEI-NMI
looks like a pure win: the PMR tax on every irq disable/enable goes
away, and backtrace/stop still reach IRQ-masked CPUs.

But it silently loses one thing: with pseudo-NMI gone, the PMU
interrupt falls back from NMI to a plain IRQ, so perf's old sampling
inaccuracy comes back -- samples miss every IRQ-off critical section
and pile up on the spin_unlock_irq* boundaries instead [1].

How is the perf use case expected to be handled during this
transition? Is SPE the expected answer?

Would appreciate your thoughts.

[1] https://lore.kernel.org/all/20200924110706.254996-1-alexandru.elisei@arm.com/


