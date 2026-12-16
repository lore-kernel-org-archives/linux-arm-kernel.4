Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D193E606A324
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Lw1eQcm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0lh17OR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=; b=2Lw1eQcm7xwAGC
	j8H0YnKJhjquyf0/2ungduXkSTslhHp/frhr5BkknRAsbj9lkOQG6zKWP4L9FEwlm54XNXWwkF+Kl
	p/GDmH2fAUaNXfcJkyRHAbac2sj7BW5JFwLtWUFWP2Sf4pDBhtEpH8Yj0fOdR4rgscHd21UuIMOtX
	DXLGPOQc30S8lx8x7zVz2NiWR+HTipcAVIZpDaBby7yc/5netHATcqVW0pMLbXIDkM2TY5FxkOnjw
	dfV06OIsKv4OFpFjtvEugHqWiCmbFDp8COxZ4zIM7A4Uj/BsjWlNC7emKtHMDn5cONBN2TVpOajnn
	pORHDLoXiDm60yXm7whw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlHw-0000000D8tZ-3Jwf;
	Wed, 16 Dec 2026 09:27:08 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlHu-0000000D8sL-1a0n
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:27:07 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1359714b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413225; x=1798018025; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=d0lh17ORDKRku3959ZgVBkCGtRlHiUb9qjnrbofS6ZiAt40QqBGDGVLqXgc1HLz5NS
         X3U+HgPKiwqvgysSuLioRDaPenzKfpp5oRAfxcFW0vdTrmVrZ8DtZHZSIm+FINPTyxKf
         AcS7FbhQSZp3TFANhcW+pZ4+ucVYfLRk+trr8H/gDfypxmvXwAWtb22B2lLUhF6HrC7Y
         fKycXxN/fsn+oZkng+UwkmG/hHqYjgtizTfCIOR+3HB0chOosabe1rxV6F61YodJdrL4
         OR8c85khc6D/DVHZvR2isLhhiZ+592QkGa3kD0Yp9tm4qq/lrUIZBVCFbsnF7ZO+6pBi
         gqJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413225; x=1798018025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=cjhz4Yv5DGiWIjGIMw22wk2g8dNYAf4bCXz3Y+qLzGp472lIWA+CMreLDywURedarn
         3Q5cOQ9mLC3x810u7sO5FERkbftMbpNjIIfSnWQD66HpQYwnCPrhn0oYbHD6xx3IItk7
         /9CHz4NHkK4xcejSSr/4K35FrKWoCcQf3JvN3ML6Ys1pZNwKO4MI6oAd91f69iGSMq8c
         ZAYSD+/9cEvkSJ4buoHl8HqoiYXm2BAt8dJeuZhh8Ewt02T8oC4y7bGQAtdTIiAxjgWX
         1HcHczVQW4i9VbXqBn245iY4j6dhpTN08t6dze3uTNOpCh/hCO0FlpMtb1Wcs96L2fU+
         Fr2g==
X-Forwarded-Encrypted: i=1; AL+hErH3JCvaZzMmuKYQOO2LB4Yihi4OBDAxTtse0ZibpD4NMOIkQ+mMBnQqDHbFdnaGL+mVhdXyv5cj3FV8CskbrK0w@lists.infradead.org
X-Gm-Message-State: AB4q+uH0dFa0ts/iQgcgp3HfoZP9kX27NEqiNeO1Pe5jPe06dE+nHKJH
	Zt/vpdkw+sOKRfWZQ8asnKsAb6W6lEueM5RSnQBv4/HniXCyXPvt77Ax
X-Gm-Gg: AZFdTZeU7wou7c1cIN2fMZNf2C7MftWPA3GqCbuxKTLym7VB36xPsLc5kBJYIflMg0N
	wwPoE994xRHCu9s1UbOQiOMj/7WkhWIbGAjOr1fPbTGbwIzzGXV4HbSaC3RVVjxzooPcoUr4AMC
	SfVWEsLQANnzwFIFvp1aSZtlfhXTbXuBTfB6mXdXYf5U9gXohsWKlxzl7yoY24NV1ulZJcM184H
	iRzT9eMHn10o8Phf96V4c3UaVogf3bhp7a6KFfX8FLY490U+zIc73K1CnCF9PEKtIvRUih4hSV3
	nk0QFeFCnEpjJous71UgB+E4MAiJP/1PWnS7miuw5MH0JEm9bqE8moAyQ4fYHOP0jNxSdzlnt0K
	d42n8BsHESieQTXAYEwXNIeDsCW/g+zjHv4ynZfpsTvc7rRtuKAV3g/QiktDEQJ4JnU5OIWdW1q
	F58vIoCp+UdnOiX+Fr9wer35tUx8bwfwvVMydVONRzw/8CCDbpd8AIx/0/EoXzk7fyL74KYHz2y
	blCSq/OF3buZwxpGqUwTIOOlzL/Zvd/vS61bRsmFYr5kxxJQ/JJWXLMbUfwt7+N+xNzOuY7hLF5
	ZDzF05Mgy91ri0hhTc6QJKuo4sjMRaV0hdD46sB7g5UVY7xKfiyCWZgeZTSl
X-Received: by 2002:a05:6a00:4f8b:b0:8e3:b266:c75c with SMTP id d2e1a72fcca58-8f0a3519981mr1436961b3a.50.1797413225315;
        Wed, 16 Dec 2026 01:27:05 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm4633286b3a.20.2026.12.16.01.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:27:04 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:26:41 +0800
Message-ID: <20261216092641.126201-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <20261210074442.386124-1-shanshanzhang711@gmail.com> <20261211051729.542007-1-shanshanzhang711@gmail.com> <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012706_415041_97C57848 
X-CRM114-Status: UNSURE (   9.99  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Thanks for the review. I posted v4 as a new thread with your four
points addressed:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

On the Kconfig question ("So if we have pin control we select sys
control? Why?"): the select is gone. As you suspected, the provider
already defaults to y for ARM64 ARCH_AIROHA; PINCTRL_AIROHA now also
defaults to y there per your "otherwise make it", so the select was
redundant.

On the registration: subsys_platform_driver() as you suggested. A
plain builtin_platform_driver() registration would happen at
device_initcall level, the same level as the pinctrl child driver, and
the built-in initcall order follows the drivers/Makefile link order
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap. subsys_platform_driver()
registers at subsys_initcall level, which is strictly earlier.

That ordering also answers "Have you tested?": no hardware was
available, so there is no runtime test. The children are created by
of_platform_default_populate_init() at arch_initcall_sync time and
have no fw_devlink dependency on the parent node;
device_node_to_regmap() silently creates a generic regmap instead of
returning -EPROBE_DEFER, so the provider must publish the raw regmap
before any child driver registers. PROBE_FORCE_SYNCHRONOUS only guards
against driver_async_probe=; the probe maps MMIO and registers the
regmap, so it never defers.

On "This never is removed?": of_syscon_register_regmap() has no
unregister counterpart and the publication is permanent. An unbind
after publication would free the regmap through devres while the
syscon list still references it, so the driver is built-in only with
suppress_bind_attrs=true, and the publication is the last step in
probe.

Best regards,
ShanShanZhang

