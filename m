Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2931A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 12:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ldN9pGVP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7KIXlWn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=taqlvweIoSd0PjNeuG31Y96uWnhBGRBysKj3kn26zd8=; b=ldN9pGVPSjtdRG
	iQUggNsoGfQhpBPwtpbM+9jrBxwvb8wx21+w/tABVDcpcmNAzzah1SlbR9bG3+hEsGMJVLJ5UmF+U
	cWRE1HTZdmujmrhacapFlaOHmNC9pK3CMwWW2Bl3eiM2/bOD/0Ydpffyw5xtS1ONo3YG/epro+HnE
	3Tg9tBERyoCWckoSTOAfh+1u/JwcdYXZIvIW25LculQXH2EBHccP/T1RX3jjnrNL6fZ6JP+9MkgoV
	aVoZ+kjkLOXUD4Sc0g8247bx8wMntmHY+/sO2WJSLTko6HC1cuaUqjFNYvbM0SKJAcQ1lS3VWHBdT
	C4lYWwkichkx/2dFzKNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetRP-00000004nBa-1F2n;
	Sat, 19 Dec 2026 12:21:35 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetRM-00000004nBI-2H3I
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 12:21:34 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1456398a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 04:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682891; x=1798287691; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taqlvweIoSd0PjNeuG31Y96uWnhBGRBysKj3kn26zd8=;
        b=k7KIXlWnKPwblKMmO9p9FgSzCLJYSg+rJI68ZTYzQw8AB8ybw9FZvD13aelTVzCDF/
         HXTaCyNyc6rVtV61zlkA2cEcXrIx9osrxI9B2sg7DnPUb9q0xuy5v/0quNJqInRUnifj
         g9RkoIh1Vl22DR1DpZkFdKiWN8Lnrea+DW38TI4KqIp2MgGUgtm69w5nZdN6yEk3Q3+j
         Haz1ECUbkMCDufOvzJ6MDGjAZPFLrlkNj2apLtJgWCrA+VlyjDsVyNP8PUN1gATt4kY3
         WTi9jgf0YRiRX2dRVUUKJ8BcY+qHAV58S6N34hn7/kU3ITIH4UPJaSYqpmkcXGquWzqd
         gKfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682891; x=1798287691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=taqlvweIoSd0PjNeuG31Y96uWnhBGRBysKj3kn26zd8=;
        b=vCym6X4G/SHbBSOmAXSKoPrWSg2GuTF3wfgG8B7tPymoxR4E1e8vhwRUdzc1eLUpQl
         P4EvAedMaoUZiTRLEHj/XPQjFma1KXTXGFpek8HFyCJHpGEbHoy+IwUqoS2P8UAmKP8T
         GFoVLjTih6jYkXwkGIkcRfhXeQGKXKw91Fwmw68IPSXLJwbgY7nywTuV8Y6BRb5Q5zjb
         t1wucYglCkbrylnDbRPp0FbjKBLPFZkElUsBIYEQZ3naKugYKlwkalTd6m41K5OAwAcf
         4WgeEPww1vzodTacHkkEEO+GydpsptO28/WjZxLrqKIpoq+oOKrNeQKwUjpgSCkEmi/R
         ZzdQ==
X-Forwarded-Encrypted: i=1; AL+hErHj1e9czR7O3J7LfZuALhB92D+Zwveu4aS+Lj4Qbr9sOIVIgkLyj/lC/DSs7XbT8LOSevrez6LApXuxdpw+OQ6I@lists.infradead.org
X-Gm-Message-State: AB4q+uHDVBAVCsldfjQs6ZnonormhSsfYjaEXgshL/0gkG0GQsL3WItx
	s59ZVEgfmkRm6Xv5YtAmxFLtByPaVVZjKMXTCeqEDurNwvrionjjkXe6
X-Gm-Gg: AZFdTZc63Y0FiCz76dnh2OiUvmxStGvDsn9GQ/v99UFhcjaDfzyQXVBZ8evKMjbDXXR
	dsxwvF8HT9MpQ1HGhtjMPdLU5PyAtgJAf7tSTY0vKfECgygc8rbUTNPNlbpDjRlnXmrjbNaoKzP
	r5wti0pmn9VHySSAAgefx+21nkX1ioaKiJYg6YH3PjtPYVccwPrCy6YUMj9PnE1XQeArree6dq0
	etW/YJfObMligecUAOtRYAGrgWoEb23ExOntu+8mFiL6yXtDpO5ZjiXBMx4O3GPUOGoQhopd6Wy
	+DY6fvNML0G43fYgS0czJZ9MeAW02ljjtcH5JFrJZkGlwWKHGi/QsVx/8QnOkeCAPImyj7eQ7B4
	W9/xmJRPbrPwEAaztbTRiwQ5VK8ijsxxcfPhFAioGsphA7qlYsfUTZ9ZaRzNtCkHx3vkH/7IloG
	XeH+F2kgqlxpsq1cP81cDTZHmrnw8iptGrHrL7PhGxA0OTZ+ySiRKsx8DywAkOpBEZw/2Zbygo5
	qQqRa/l4qXVyA1ri31+hdsZzZf6jMDRicRFYk0kPS/tIavYXzcp0nLKodiL91e83J+t6AaDW5XX
	UZ6OgRUCdIrrFG+qkIr4iVuzhFleaOmJ655PJoyT3LLv3ymylFJoZsPI6AN/dhfJMfTIC7l9c+s
	I2BhXo2rc/uLqnbFr+/UThr9jUPus7ydR2Ufn/Vl+Z53j23jyqyg0lAvfPf+9Zd/P4JRV7sDrzQ
	==
X-Received: by 2002:a17:90b:588f:b0:3b9:4cab:8d4f with SMTP id 98e67ed59e1d1-3b9b654cfddmr1130193a91.3.1797682891344;
        Sat, 19 Dec 2026 04:21:31 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-19df-e520-541d-525d-362e.dynamic-ip6.hinet.net. [2001:b011:2019:19df:e520:541d:525d:362e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm1184580b3a.51.2026.12.19.04.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:30 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Yiwei Lin <s921975628@gmail.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] PCI: j721e: Fix runtime PM usage counter underflow in ctrl_init
Date: Sat, 19 Dec 2026 20:21:21 +0800
Message-Id: <20261219122121.2657-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218182747.2253251-1-rathodpriyank@google.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_042132_661748_D1355C99 
X-CRM114-Status: UNSURE (   7.31  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/19 02:27, Priyank Rathod wrote:

> Hey Yiwei,
>
> FYI, this looks like it's already covered by Hans Zhang's patch[1], which
> also switches pm_runtime_get_sync() over to pm_runtime_resume_and_get().
>
> [1] https://patch.msgid.link/20261210101806.1932694-1-18255117159@163.com
>
> Thanks,
> Priyank

Thanks Priyank, I missed Hans's patch. Please drop this one in favor of his v2.

