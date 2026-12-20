Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1258606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=We4Jc0bW;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=EaSPchqT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1UPOmcl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2SkQma/R4NjbjroQpmfxqZ/kqyLOLEiyCbNtDnWRt0Q=; b=We4Jc0bWkyfl4j
	6odt0uTVFONuXH5RweCHiKI8BfS0z7RVHvmJCTgBA9yZyw1HiEZirrwxUtRcsSEw3DKE35wUzqb78
	sMhHzpxrBJ5vKQeySbd0WbTY7UjlK7/Kf0fE1z1m4wrvSX2d4YidPpO91bD8aAL1p/Dd4lOUAYXHy
	hFaak6UiBntZqQ2WM3O6Q4BtwEhymR4eucCwjQfjxzQ2ScbKT5kWSJpzjvs02jgGO0hWNfqZ8TvZe
	RhRYWfhsZDUfHuYaV79oN8Lli57hCZHD+864ekjUSHd5i0MnVd0Gx0qrn/PKZ58fP4vBy7tqnAZKE
	HtNZHuL/sz4JPbCY86Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHRk-00000006Hpf-1BTF;
	Sun, 20 Dec 2026 13:59:32 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHRi-00000006HpB-1GMM
	for linux-arm-kernel@bombadil.infradead.org;
	Sun, 20 Dec 2026 13:59:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=2SkQma/R4NjbjroQpmfxqZ/kqyLOLEiyCbNtDnWRt0Q=; b=EaSPchqTWtFw9bgUHKh9LZ9uuC
	Bvpejq3O3z6gdinXpDwUyxO2R+harDkBPToBCLgLXJwCx/vcYWQpTs4ZwOf17JUIx+DspAYtS1Rhf
	VPTzHR/qUBS3U6so0cJjbWcCcpde2bv6z25YwbOub9JyJzDv8Ujj+/WvqywhgEy0NL13SP8WsgWiq
	IfMYiQ4a36faC/sBLiqdFRaISv/fe7+fgi9P98dPN5mszfDzFE0N6qaiKn2wKRpPusZNCB2L67fcV
	w+1qEQ4p4xKj+5rXBQUD7k4+LF74m3ZYaLYrZ0tb42BPrACSDE7mw3RM96QkV7OrS/+CmR8fWs8h2
	EG/OPTxA==;
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHRd-00000009rlQ-0QlZ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 13:59:27 +0000
Received: by mail-lf1-x136.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so1868271e87.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 05:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775161; x=1798379961; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2SkQma/R4NjbjroQpmfxqZ/kqyLOLEiyCbNtDnWRt0Q=;
        b=M1UPOmclhaTtipDI2mOsRy44L41Ozm3yoAHgDvglexXw7kusciTeN6aVl5yK4LTxbX
         9PfcGhBjb18Krp8aeCbAUWKJPH7Rzw2Jv4UY6Uai8F7xt0Be/dry8aZLRVrFh82tu5gF
         9qFHUnbLB9qQgsFhKtjbbjlKLfyl/ZMyllzQ0AI1IS8Cjf3b+PUqWauZmsx+IFzxSorh
         kfIXwFmbah5n2J62iSuWnLCgzh8+C9dxEf6uhLcC8Llu7M/YqTUSMUlcq/VCxnyOXHp+
         6JvPFw/dLzRnT/Sa6xwI6FO0VbCCI+R9zu7MKr2PUNlHrFkEy6wZKm1eopncy0/45MAn
         xk9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775161; x=1798379961;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2SkQma/R4NjbjroQpmfxqZ/kqyLOLEiyCbNtDnWRt0Q=;
        b=ixQe02xPtCwwbCceTQh/nKS7YHBqgBs8E+aOGdMmemNkes0HcGzVINzKpsfrdNFWR4
         91A7dp1bxEcgVEz8i4urhCZntarRUu+tnlDxUxTQGCQnlAsh//1bShp+kkf9h5OxOqvs
         9HPAOp7ZlfQA6rXux+yjb8tmeK5rfyhHToRd5hoWd7BYpvoua2fsJ7kefaFbTlIffJYg
         ve/koZj9F7VpW2bvLvomYy8grMIfnfQTLTYkjsWv+/9UGMAHGCAHaRN+tZWw9vgWYEju
         9RX+gZCqaMUlU31Nvr9KKYxSSkdQBKjTGU4ESgsCn0vcnYfSpW1jvwrHmkgseMF73hGP
         H42A==
X-Forwarded-Encrypted: i=1; AL+hErHSJ6Vhevcze7KVGq1OBURcJ+H8Qj1FnbIgQQardyfS2H8JccjPRTaY+HCq4dgRdUqvS0VkMvKEDwRIEbf8r5is@lists.infradead.org
X-Gm-Message-State: AB4q+uGjq+WSFzgd2TlPgfOkI8Vjw+iNpg4ZvJTPBl3fxMRgidKCyonM
	gZBZMa4z4z49U42VDLHGu4d3+No5gu730GxFH12OX+KDiMtbNQmTGsT0
X-Gm-Gg: AZFdTZdL8s5b0PPg9yTO3nCqziw6pQXU6q+0BPz4lpc2TG1xaO5Yhj99K1GaQuxTxhJ
	e7fUqe68nowM+KdFyixc1DyN4TCrLi184f71cf6/UmnMk+8XYv9xuCfp643LYx7/j9ZoVCoJHFF
	zd2rfK5zv1X+XjMcjih5yjoaPPclwtWY4jNb/oSIxHz9v+jK+72UHlkj1Twq500m+wGZsSrQzTi
	Wz4LpkIim6gonIuTwRa28MuxO/sfOCZCNxfqy4dDnoxD9BRZhFSgnPsYTxiK9cGIxw6sxn92aNY
	Kc+G8TLeY1VpjOM6uUaNOZVHDtnOTZfQGfyLlcenYfg4TKKbQeUBE7lj4qdSnXkUlXzyAZrRBDo
	yM9cvrGIBl7M3kN7UpcImiBGCTiFCoQVFDtee+D6SxUt3dCZ3Gyib2KtJeQ4X1bRAmYaHlzhZsB
	omdCA71wlmI1oDIPmw5mgHo60msri1tFoe8gwZvEUeKVs8SNEhzAPGLSryeAqUZudqfbOkRbxpY
	dKNt69+F5hB0yDr+qFkNlpM8PXaFviVfgVK+N9u7UC3Hp6p2ptvvsF/AJiBg0EbzECddYEWNo9y
	X8eMCwv5zj8h1xnxeoc/yYt1MHkl4ahjTYLiuzH9579A/egI7NLqRjAKbvPlLnN1J4Zw8PU27/0
	6m1HEp/2H2A==
X-Received: by 2002:a05:6512:3d87:b0:5c3:9936:bad1 with SMTP id 2adb3069b0e04-5c580a43394mr1176216e87.42.1797775161069;
        Sun, 20 Dec 2026 05:59:21 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c03f7170b8sm1910701fa.38.2026.12.20.05.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:59:19 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Andre Przywara <andre.przywara@arm.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Peter Waller <Peter.Waller@arm.com>
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
Date: Sun, 20 Dec 2026 15:59:16 +0200
Message-ID: <20261220135916.13518-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <228b6779-9262-4b73-9864-d887da78fd0e@arm.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com> <20261214102017.132957-1-artemmartus2012@gmail.com> <20261214104358.138226-1-artemmartus2012@gmail.com> <228b6779-9262-4b73-9864-d887da78fd0e@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_135925_312035_51717703 
X-CRM114-Status: GOOD (  12.77  )
X-Spam-Score: 0.1 (/)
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

Hi Andre,

On Thu, 17 Dec 2026 12:57:49 +0100, Andre Przywara wrote:
> I don't know what os_check is about, but changing the fallback
> compatible sounds like an ABI break to me. Apparently it worked with the
> old string before, so why do we need a new one?

Until Gregor's series [1], the D0 Pi 5 dtb used "raspberrypi,5-model-b",
"brcm,bcm2712" from its include. That series gave it its own board and
SoC compatibles without a fallback, because booting with the wrong dtb
crashes, and Krzysztof pointed out that the D0 is a different SoC [2].

One data point for using both: on my CM5 (D0), "brcm,bcm2712-d0",
"brcm,bcm2712" boots with the stock firmware's os_check enabled. In
next-20261211 the only kernel code that matches "brcm,bcm2712" but not
"brcm,bcm2712-d0" is the broken EL2 virtual timer workaround in
arm_arch_timer.c, which bcm2712.dtsi doesn't reach.

For the CM5 I'll follow whatever is decided for the other D0 boards.

[1] https://lore.kernel.org/r/20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de
[2] https://lore.kernel.org/r/20260810-versatile-hissing-koel-7fd6e8@quoll

Best regards,
Artem

