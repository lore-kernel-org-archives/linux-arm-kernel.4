Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21D0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yPOStyPQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfCcY0CB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Subject:References:Cc:To:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sw6KKTAcyb12U7tOig3ybOsepTtfDMS4wTfSqLwElkM=; b=yPOStyPQHKKtKk
	ik5KwIoAHtCxHPXp+rptIfO+9V0u5HfX+gHiPfglEAL46yvy2Y3C2DK0plvRxdF1FHJD0PE0bDM+W
	9tshf/OUmKiap88Pg/8jNBXnypqIjxSTZzJk/HpUfSrbGPn5zJ/uEyAiU81anQsak96llVOJiqG/1
	ROEI3dAFPnTnOaEzU8VuSDAe76OADAPSaNw1mlPo9QwBtPpv9P9WJfxgDrNkQyq0V5oKRyuB0Pk9C
	8UeB71rMTn30QsZ2Oe6Ae7Rl810PRmfvRkdN8M00a/6QyZZ+YjncZHEZ8xfjw6x/G7iyfdCRirjBn
	rKapU4GTkGH2yLHvj1yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsJV-0000000Ct8d-2yu7;
	Wed, 02 Dec 2026 21:56:33 +0000
Received: from mail-oo2-x0a.google.com ([2607:f8b0:4864:31::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsJO-0000000Ct5o-1tVK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:56:30 +0000
Received: by mail-oo2-x0a.google.com with SMTP id 006d021491bc7-6f9b24c99b6so4162224eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248585; x=1796853385; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sw6KKTAcyb12U7tOig3ybOsepTtfDMS4wTfSqLwElkM=;
        b=bfCcY0CB5Ue/3elofTM1IEVwxODAAL3Nb6LV7Boc/Vg87ygu8ai0zxr7ELhYW42lVC
         af52VsoOchz7Pen9U3NxAxZsfGKkUKAvfYunVDzF8S5Uwr6XGhkD4SdfClDLNmwuk6Cx
         Iwd25VJN01kVWK19abF8GlGUPhW3y/LiMAKds57B1YGLE2wwahqD8QwapLuVLaZa0/o2
         Sl2t/92I53ffrzkw1Aq+fmgWFUKlwTvjSQMTy+XuWEkEElIgYsThqqo9PG9mTCxTnVpO
         Ey26shmxZMerpJSiiKnQUYESW0s1Wf9QxgM6Q6vvq1AIFzI/UHt02Q9zwcmO2MDVbPvE
         h6PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248585; x=1796853385;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sw6KKTAcyb12U7tOig3ybOsepTtfDMS4wTfSqLwElkM=;
        b=2QOir+lPoSmPtzBcCsMqO93tBU+ztBlgq3yw3hWQKv5BMU0cKtxsNYucfCx3wb9JQA
         EwLixuopUt+g95ZUXUT/fX8C9BJC86qXkOJ8blC1xvREDD7na1UkTXkc9v6drrZS1p0q
         Qo39JY4wkEKYCc5nLtnXfbBw7pxOBFCsqJoKQZjNM+bnugWqiqeGcVEYzUWwVCoYSjyt
         Woj9la+KRU+t4cstG9GIjJgy1WaQDsGTLw3vUuWWBMbEwpHRoxim+NeAXwEBahB8iKHM
         NZEDS9xNQMNVJ5soipi7CeZNMaNwNmKBKMx5Lv5e8K1mqsJwqjNozAQ+dv4+mZ5WkX2F
         rA3A==
X-Forwarded-Encrypted: i=1; AL+hErHKnM5KUOdv0uTOsM4mQXhYbeGZSHItFYYkEC/YrR4ZtBl56ZZQ/ap/pY75O0lhMStq4g9r976EAx6EZOBn3zfS@lists.infradead.org
X-Gm-Message-State: APuU4Z8sGX+Ra2IpcCc3NIDhDe2j6HgB3ZZS43M7GECo7gpz7sFR1rVW
	EHaFiNYJr6R89cVgst+dBbt0/po4Eh7x0M8K/Nm9RRYsz/19HhbzLNBF
X-Gm-Gg: AZFdTZfIVZqLYwNNOQ6ii4Y91zWS+8JWDmhF/6g3Arj8QtoI9ZoN+uz9cbx2iHUhpZs
	DT8FTOIKGdoZzPcCtmDs7TcLHxNCHlWIhGNHaspmPzGf3blfd8l+iv1PX5JO0AJ5U3cNXzj+GED
	EzWhknyWga8Lmn/JpKrBZTkcASNJtzXpPjKLDbCPyGbuTEV8hstz8dEx03yTNrfvF7GI6cFdztD
	HSq77kdv/9upKyuVagPBwF/EywbNKWrWUt0a0/Rku3Fs8wz483bh2NKKdesNzOpf0AmctzUwoDc
	X/IKVGg9MtnMpfg5klot90G/xhR0EImWaVoxW8LyU4O/XUvth9pplbUfUIPG60h/hBZBH0N+9T/
	+K8MsWos5sAF32xxk/bUdffeTPHPyLeWCNylpVhwrz4SdNQDYcAPr82869aHpHFBZnRpdp5Pn/E
	DNb20Hu5akKR1X6MQReuF6sO5ogT3VU6YVRaY5o4LyBCfyeew4zgtCN5MrhvF8V2F/U9R71uues
	WOcoIRRGG1yVws6c1zyRRKKUQ97vtbq/SkYtWJ5e/kUTQwP+GQUGBguH+jBTaT5X2Dpzsar64Cx
	vB7FmlzUsxif2l2Iv4lAP9olSnmP/AhNYxNaXr0p6orggYT9atwZDrUr7VpnHpc3gbfZurH+NED
	XnkMuX18gv54yDyJ5FQ==
X-Received: by 2002:a05:6820:1c93:b0:71b:d05d:6a43 with SMTP id 006d021491bc7-71bd05d7e58mr4195659eaf.7.1796248585352;
        Wed, 02 Dec 2026 13:56:25 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d57csm35672249fac.1.2026.12.02.13.56.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:56:23 -0800 (PST)
Message-ID: <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
Date: Wed, 2 Dec 2026 15:56:21 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: akkun11.open@gmail.com
Cc: angelogioacchino.delregno@collabora.com, bmasney+clk@redhat.com,
 conor+dt@kernel.org, devicetree@vger.kernel.org, jbrunet+clk@baylibre.com,
 krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com,
 miles.chen@mediatek.com, robh@kernel.org, sboyd@kernel.org,
 wenst@chromium.org
References: <20261129014745.3375923-15-akkun11.open@gmail.com>
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261129014745.3375923-15-akkun11.open@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_135629_863417_5CA80810 
X-CRM114-Status: UNSURE (   8.80  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.4 (/)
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 10:47:26AM +0900, Akari Tsuyukusa wrote:
 > Migrating the MT8173 infracfg clock driver to the common probe/remove
 > helpers stopped using CLK_*_NR for onecell data allocation, causing
 > a out-of-bounds registration due to an missing dummy slot for ID 0.

Tested on MT8173 (Amazon Fire HD 10 2017): v7.4-rc5 with board patches 
and the mtk-clk-for-v7.5 tag merged in, KASAN on, two boots each way.

Without this patch, KASAN reports an 8-byte out-of-bounds read and write 
in mtk_clk_register_cpumuxes() at boot, just past the 120-byte clk_data. 
The A72 clock can't be looked up ("of_clk_hw_onecell_get: invalid index 
14"), so mtk-cpufreq fails to probe and there is no cpufreq on any CPU. 
The A72 cores stay at 851.5 MHz.

With the patch there are no KASAN reports, both cpufreq policies come 
up, and the A72 cluster goes up to 1.807 GHz under load, the same as on 
7.4-rc5 without the tag.

8c9dacbf42f1 is in the mtk-clk-for-v7.5 pull, so without this fix MT8173 
boards will lose cpufreq in 7.5.

Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez

