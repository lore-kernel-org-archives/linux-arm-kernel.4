Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302C4606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y0RK8pQu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVwJSX6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OYy8BC0IpJWuo2Pe4EL48CT7FqocD6DrMTP35rYsdRg=; b=Y0RK8pQuAqDsTd
	vFyBfZD3T6IVHbwWX/FowPeeXEs+pcKgSMGB9sqvH5eKB4BnAo6BPaWbhl4dPaCm9hu4MK5VIfUQA
	3neYOaI9Ts2T+CnQPSGpP7NSi+hT4Ju/4yrab0NgPiwWyMHnIOsUxJvK4SL4FfNtMuyRS64csqtVy
	eV3+PRoZtb1ZJ3XDVMrT+3leAk3BWIJBYG3AUsBFCW8JuoqLot6fgM47tBAQ12JbivPnaN8asp6zx
	6Vdu4NTdAujrc/wH13uO/7g2V5nkXTJEbKWqlRh/ofZ6TIxTj1mosuPc2CEL9Xr/8K1Dtf2oAeDl+
	Yh89bJWANqTJzWYO7Gbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7jP-00000005mhj-0MlR;
	Mon, 30 Nov 2026 20:12:11 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7jH-00000005mf8-3Si9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:12:07 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso110079205e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 12:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069511; x=1796674311; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYy8BC0IpJWuo2Pe4EL48CT7FqocD6DrMTP35rYsdRg=;
        b=SVwJSX6dMy9snMH4G6C+91SLcWgjk0tcffb6h0WZcajsL8Kii1kTN/vm75DtBfSL9Z
         CFnpp6tN2E2tiV4Elz0REt5xK2G+kUf+MRUeo4PEZ5eyFMlLTzHhf4RHAfDWyPr9TOWx
         yPgszoqoCHLAG4rjJuSDdu2t0JGvzaG8DSd80gzQsvGvFjjCmm0gRFXc0bQ9U6zpZsCL
         39BuNIEhHHv+kH/WbEyLgwJfrvdYQ2BncjcZoa4JwRazorEpQeDFIT3ETEs2CpKO8BVK
         ppapqcrEOqk7T0SF1LGRhtxkODH/zLVob9xjsB7TOX/aC12Xt3NODJxY8czcW/59jMxK
         R/UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069511; x=1796674311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OYy8BC0IpJWuo2Pe4EL48CT7FqocD6DrMTP35rYsdRg=;
        b=1gq5YCJUA9mgEkpO0S76ybbKb+HyJcFgvntZpyImB7toEixCiebdVQ1a9aZvLTmYb+
         wScpGqdExPhtAyGo0aDddNsw48cmsFFYRWF/ez51sj+ka0UOvyX+XZN4Ib23JZnzZGkr
         o+GFXS+w8bZrIE/Ha0+Gj9h8oxz4J0ucY3nLQ+y/A9ra//re0+8lHMP2/zxjzrqngveu
         SSYenEhwtygKkrEVdwgDsoV3VZ92rn/udDFOu7Fzk6r1/ET6nINtuC7oqdenKdMvc9HW
         vSgQgiH5c5gH+JEI6zgrwbRvu+nhlNkZiCLAHfEH0PUScSdpT/ZFEQdSjLX+M9tnH7Jr
         xvLw==
X-Forwarded-Encrypted: i=1; AL+hErFnmUB2vYyTuXrXuXFKiMYvnP1cjNydAvAjdcnWoy6MzF8fOpaOjXby5maG/1V9r1p/zopoHDjQqvEsyP+Newo7@lists.infradead.org
X-Gm-Message-State: APuU4Z8mvZcwuM/5/1ssuDV9/gsZZnhn8dO3tYd5DE70cw+kQ3NmTdMK
	W5pUZWkvaaXJkCOI+usioi+xCvsqua/RMCNepBujnF9md5RjkSsBVIxR
X-Gm-Gg: AZFdTZeDyqslWpgU21QoOYfj8ZVoBjvbcOT/P8XIiY3D6C9uvLiOt9fyX0ZZTjU1LpX
	1mxRvgWwyVYqoPPEKwJpCsfXYlDcIViCpNm21YaFR0cRcrTyBupU549H45MVjrYJ7xV81/XdQM1
	Dn7PMT6qwraDVzmGRqDbP5YD2uxLGDBQ0O6+YeHIcu8y+plq2o9ZmCUCGAPk57VhNfGOMP2tUCO
	K/qb74FbI/70/KUp3p4Pepj1cP402ddfH2DcU8ufqwU/a+/PWd65ZVyfD1Sr8UagwL3w+7cckjH
	Pke0NaU91Qqab+YDxKcmr5GAPcS6wJiXpwfwCPFAVIst2LWRmEeIlH8ZCvoGG93hjHWO0+UQ157
	xvo3UcRKOIulJCEmeshI5YCX8BTuXfmcPVGvp7BcmmbaJx47MYK5EZj8j+S9cdgJC63pHZ9MqPA
	o14qJokswczf5MfY0Czk+a8OIECrQ9nw5bi+sAoWZX4vzi+q/iIt5phkN5TpjodjLf66+k6QjzK
	qpuTiTH5za9hcqfNkXC7Mz9amCMeiiUE0BpxwZcuh47lc7DqWFXMKuk9RIJ5d7IixVMmbO/w0Pr
	990+WxYMDp6DOgar2PCGzmIsW9H7qY3tpojPr9PaL3HSXA==
X-Received: by 2002:a05:600c:848d:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bb88811da9mr719722375e9.13.1796069511159;
        Mon, 30 Nov 2026 12:11:51 -0800 (PST)
Received: from luca-vm.lan ([154.61.61.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm67272737f8f.48.2026.11.30.12.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:11:50 -0800 (PST)
From: Luca Leonardo Scorcia <l.scorcia@gmail.com>
To: devnull+rva333.protonmail.com@kernel.org
Cc: andrew-ct.chen@mediatek.com,
	angelogioacchino.delregno@collabora.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	lala.lin@mediatek.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	matthias.bgg@gmail.com,
	robh@kernel.org,
	rva333@protonmail.com,
	srini@kernel.org
Subject: [PATCH v6 3/4] nvmem: mtk-efuse: add CPU speedbin post-processing
Date: Mon, 30 Nov 2026 21:11:10 +0100
Message-ID: <20261130201147.439221-1-l.scorcia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
References: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_121205_426432_37C7EE11 
X-CRM114-Status: GOOD (  11.87  )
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

Hello, I am interested in this series as I have the same need to identify
the cpu variant for OPPs on MT8167A/S/D.

I have two questions:

1. Is post-processing really needed? It seems that nvmem cells can use
the bits property to retrieve only the necessary bits from the cell, e.g.:

  cpu_speed_bin: cpu-speed-bin@40 {
    reg = <0x40 0x4>;
    bits = <0 2>;
  };

To me this seems more intuitive than driver-based post-processing and
is already supported by device tree syntax. I did a quick test and it
seems to work, but I'm sure there's some step that I'm missing.

2. Am I correct in saying that at the moment there is no upstream support
for nvmem-cells references in the operating-points-v2 OPPs? How do you
plan to connect your new cpu-speedbin support to OPPs?

Thanks,
Luca

