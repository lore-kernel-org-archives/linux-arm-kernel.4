Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FDE606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oe6J9rlv;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UrPfp+qe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=; b=oe6J9rlvvO7UtK
	g9BX3ekY/4A5OtIEAtRI7haHrzNHGrp4hMrHSIg0CaFokWeh6KrW2oNYyKr3wa4xFpHIrAlhLVoPz
	Upw2ewupNLiYFHH1nGAC25BIH7gHFb5drSqPh07vzSRDscx+5yUtEV1/Ds35+Du+YTi1KdF3WaX0g
	U+9HFPwecRhSjNjB5v7R6EXi+ut6OZ/YWsQNGHFCObMqTMvekeMiQkx4017fOdzS+o6V3KvKBZdWr
	2pWr/XUCCZPSZ5gSJlDYUHO/r4BLPKx2COaHLso0oXxuEMOdvP1aKtHvkG7yRwWTIijFIU9X1mE4R
	I0i7rbCzjrPzDHz8QWqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPWY-0000000HLa8-1fJO;
	Fri, 04 Dec 2026 09:24:14 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPWU-0000000HLYb-1up7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:24:12 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso5183415e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 01:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796376248; x=1796981048; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
        b=UrPfp+qes2J4BKCatArFrgamdImkW3tINoK4BQdk/QtnKnWnMDH1p9fzmuPnmOybLx
         ORXNcg51vJL2VI369hnkG5UDOibR0yhkiyB3eNAhqZsQYDQAMN82q7bklpnn/Iox4eKS
         caiQLGe8qo72QGCPUGfFhmT7puqdKNw0vPqFkPXDM0jc4p9CU1tMEvj6/IqtzHXMO9jG
         eXJ30y24BdPnLFiw2zG14T9Kl2dGLyW/PR6tQAGtdpaPwBPRhounaEbZ8RMtlEmC1bhZ
         rZzLgXY6s7dQnrtDdjEEHNyfavIGbi7i3ylumucgwOktZpRNzjEa4EH58jWo0nCHhCrb
         Rvdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376248; x=1796981048;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
        b=y6XQQVRasI+D9IJWkwCmX3a4d87uXj5vzejto6ptjiM63pqG0fLhYTs1M4EkSKQEmx
         1Wz5EdVxliuY9Kv87ZMRPEP/S1q7hMTuRMbEWoTkxWJNkcIoMHYvwVXQ3TbrkLdKW20/
         Ba9c/11ggWJD2S/mtiRBm3sMY4efiqp9PeH+co5fN6GEy0lcAVjrz0Ht7qfjrEISQysA
         JAa2KC7IBwjQkCp3pgmiFNLfrma7/28J9HGcRDh91t3aHE/pUe4tibzMoWXC42vPtEB7
         heVd/RvyRMkuD6KFUuehq9nWFOmyEZ6FWbFD2O79sfTqPHuyj1IHJzBXZwb77C3Ytvjc
         zPtA==
X-Forwarded-Encrypted: i=1; AL+hErGmX2Wdj7QLQQhfBTW1BH+HPckkrgGK3F4sk8hERdqw0vjDTTOpEy5jykxoToeoNaw5FWDlUB6edyMzQbAMmpfT@lists.infradead.org
X-Gm-Message-State: APuU4Z/l4dOeKchzWITJIz9EkoyDFiaZHp42uJ5dBqRuGmJ1Aag8HtSL
	t/qB/Ax0U7J1HNvhORNGeJR1RxpykFAbGEIPb580Sal6ZkM+SoWu9acSRfK0QU6s3Bk=
X-Gm-Gg: AZFdTZf+eCkJ++by4x5z/7QRgjWN/lRPWiEjYqTLy0neT8lXhopHjSMTklFXsISh7UF
	T8pTA/oIk1YzUmLlj6MpkV01QdSjBn964Md6wln4D8cIQJC2Y2ULcI5+NTvyOfrYnJeSJKnfOkE
	xSGjte9hNzG0geT8yxkjBZQratAe5zJFD9cZ13sXzLVOPHngYH6q1gonbytctxQ/rXEp/PQ1540
	l+Unj8F5VAS1PfnYu9TK8VBNBaSbI+VKgw244C2vUNvQvfGWb+Hz41g8TYYzYJrh+3UXvafriTy
	IZjGAYs/2fXWHn7Lg6qIOm/pbz5DPrBVBdgTfBtZe5447JbLvC2+yMrjGpwAip1+RxBGlwmr3dM
	pvMtmYCg2UWcFAXOWPlxgY8gma1e0yO5ZGdWuhgNAS3HO6GEzEq2gAoP+xmRVQ4KCufg1hQvz9D
	/qRk5czoUJWSFo70EdTlmbXraHrViYb0fO5qTc5iny1Pi++yA/M32Cme1AKcmEYwkVh5SHcH5jn
	wAHd6fYIZYe7UslXjjGGU0dnY2V8Jhw2oLfkkj9dPGyMRSRbyhq42T3BKTZp2XYiu9O8wFavJ45
	Pc38cRCX/oqu6Q/kj/RssDeCIM67nLAYKPVOTz9Wwe6b5nbf
X-Received: by 2002:a05:600c:3114:b0:4bb:665f:7e52 with SMTP id 5b1f17b1804b1-4bbeb8bc05dmr27776635e9.10.1796376248680;
        Fri, 04 Dec 2026 01:24:08 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm39809655e9.3.2026.12.04.01.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:24:08 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 "Thomas Richard (TI)" <thomas.richard@bootlin.com>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Dominique Belhachemi <db@domibel.de>, Doug Anderson <dianders@chromium.org>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Hal Feng <hal.feng@starfivetech.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Joshua Peisach <jpeisach@ubuntu.com>, Linus Walleij <linusw@kernel.org>, 
 linux-clk@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-tegra@vger.kernel.org, Michael Turquette <mturquette@linaro.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Naushir Patuck <naush@raspberrypi.com>, Nishanth Menon <nm@ti.com>, 
 Palmer Dabbelt <palmer@rivosinc.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, Rob Herring <robh@kernel.org>, 
 Rosen Penev <rosenp@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Tero Kristo <kristo@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Thomas Abraham <thomas.ab@samsung.com>, Timo Alho <talho@nvidia.com>, 
 Tony Lindgren <tony@atomide.com>, Wentao Liang <vulab@iscas.ac.cn>, 
 Xingyu Wu <xingyu.wu@starfivetech.com>
In-Reply-To: <20261127192620.3443537-1-lee@kernel.org>
References: <20261127192620.3443537-1-lee@kernel.org>
Subject: Re: (subset) [PATCH 00/10] clk: Fix OOB writes, UAFs, ERR_PTR
 dereferences, and rate-calc bugs (batch 2)
Message-Id: <179637624321.3916230.417624864974852305.b4-ty@b4>
Date: Fri, 04 Dec 2026 10:24:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1275; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=A+cJcaUZmXadE8evZl3wI7siVobWxxlb0DHUApQgbA0=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlCbduzL+9gffrJ07ZC6dXFwEnXTN4uvXzdNNMpKsCz6
 Luz1K9zHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhI0QaG/4kf1vnP3CnspRK7
 jeunllVsXsg0y7PMlnu3CbaW625lmczIsDl725RjdVt8Pc7fbX4VdNGjw2Xm0fdbTe+ckWr6Ipi
 dxwIA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_012410_678720_2A7ADA6F 
X-CRM114-Status: UNSURE (   6.91  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to clk/linux.git (clk-pile), thanks!

[01/10] clk: ti: fapll: Fix output clock array allocation and bounds check
        https://git.kernel.org/clk/linux/c/2a866acf9b7f
[02/10] clk: tegra: bpmp: Drop manual clock unregister on provider failure
        https://git.kernel.org/clk/linux/c/b473edca8fe5
[03/10] clk: starfive: jh7110-sys: Use devres for PLL0 clock and notifier
        https://git.kernel.org/clk/linux/c/e625469a8c8a
[04/10] clk: starfive: jh7110: Duplicate top clock bulk arrays per device
        https://git.kernel.org/clk/linux/c/cd2dd80440c1
[05/10] clk: rockchip: cpu: Allocate rate_table before registering notifier
        https://git.kernel.org/clk/linux/c/039aa70776a7
[06/10] clk: tegra: bpmp: Skip ERR_PTR entries in tegra_bpmp_clk_of_xlate()
        https://git.kernel.org/clk/linux/c/f7f4c102cfda
[07/10] clk: rp1: Propagate determine_rate() return value for PLL dividers
        https://git.kernel.org/clk/linux/c/9d15232e8d44
[08/10] clk: rp1: Reference secondary PLL divider clk_hw in parent tables
        https://git.kernel.org/clk/linux/c/f94ba5db0590
[10/10] clk: versatile: icst: Check kasprintf() and put parent node on error
        https://git.kernel.org/clk/linux/c/443452dcbcc9

Best regards,
--
Jerome


