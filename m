Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CF7606A337
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g7ufNRto;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1jPoDPi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FYGS4i2zjI/KCejQDXtBI/UuyjUEtxPinfJnXpKTeO8=; b=g7ufNRtou9DWgw
	aIbANi8RPSEF/7GYvKZKEr/QvAe99pO1Vgpz7omXZM1IlepbCPw9dCqsv80BVT5RmndgeGB1KFrhE
	nu5wtKrvlynRCBwuQnJl7FWr4BCMnWgPtFMUBs7RzJ0emwdTtvQhM+cDvnj+DiJmeMSjHtR+RlC3l
	eB3ya+iVA30Sch5Ann1SRO0wOKRb2h9jrd7m9npu2waLM4/P6ZEvp+misEz5jnOV/9OTiA4s4LUuJ
	R9toMOr0G2WyeWhSmcssxGKygtUlXcmw8T2+oKoEl8B1wYOvtWkm1Su3P8aXrvauR03Aj+uqTnB5d
	/hyR5FPU6TWHDYzDPKjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZtS-00000001RKb-3PJd;
	Fri, 04 Dec 2026 20:28:38 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZtN-00000001RGf-14yx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:28:32 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-387486ad5abso2063960eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 12:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416100; x=1797020900; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FYGS4i2zjI/KCejQDXtBI/UuyjUEtxPinfJnXpKTeO8=;
        b=E1jPoDPilI+gYgE1932W4irFGD9Yfjvyjjl/YSGsMVGTueKkoa+E5xjPuv9RMsvlMa
         NFyYOhEwuAfsH8wk5+h0AAK1IMdtwV/xLTrjHNHWbSi4FGCYg2ncCtJirxKP8PKqM7kl
         UgAKWO13CP3ybEKLaRUrYuzkdjx0P5uGXtylOFVhI0yFC3+JO3CLzWXwYJtMQYd/rKd8
         8Aqbh8ml0gEc/RSQ5w3/7FUa/P9LFgl1neXxzq9OxH7LbcIlSr/FMC8DdcTN5mK3cdcG
         RVMQR8rrvlsuJNcLsUCyFh8QMD+qPUf8F/UO6qcDMfzejCJezaV/caeYHguKHeaqH/uI
         lyxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416100; x=1797020900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FYGS4i2zjI/KCejQDXtBI/UuyjUEtxPinfJnXpKTeO8=;
        b=q5TWOth2mQ+0yFrNhK9sErkEhYNWejjkPNUi4rpBi/Lpna/yxABztJJKTtBxhkALhD
         Ot6dG1SYjL/vYh1e1LYjdmHqWI62e8HSKfgPnVBOt0vi3nZ+JoIC+IXvLnPsBpN7jMaG
         0mbTEH8YnqLbqWWEJh6Ka52xJ2cborDnCw0p2h7zjDLBDbAJtPtpOwXpavYdjOXXScwt
         d+MOTnZ2YuhYpOAEDKMJ9Uv0uonw3qmZn3wUIHaOhHXNDQGec8UP1GmHFx20+RWMx+qO
         r5D8AHYM9MyQ0zWCmJi8O1p+GsEMsOVhYs9ZtcZb8ZsZOkTn/ACeV75qFSCe59s8b6sl
         lb2w==
X-Forwarded-Encrypted: i=1; AL+hErEcZ8/VxdkRAnMYTDwbXbnvWm50CCVYw7K1Wwwr5Pfhoe0EY/vD1kVithjtotpct3/luaopmY7slEI33JzuuDU0@lists.infradead.org
X-Gm-Message-State: AB4q+uF1M/XpWHHBUfu0sy9fgAELcxT1qLCEUJ4MyrFHJ7LeAj9ITtzm
	NHzR9Mlnq4wjKIMCnJrLno68Ph2vsxnxyTC7qTRriLFgXgj6AMbZzz64
X-Gm-Gg: AZFdTZeRMlUuxrJUHBUzI9Ayt/eEsgfV7e6I7tLVMhx2zQTCLSFJ+cSbxTGOZDYN3QC
	bzPUhjJSI/BEEZDAKSlJ0pVfkiwr6h8P3jvuByxBOaSeUX+5KOngMukcqqh/UaMrP7KmGoIlpLD
	3k2E/4mp6N5hPy6KOvROJ6XQ8XhYdMKQIhdN5bJtnckgqPbUUayAk4ly8iPNpjuTn26ikoK2bud
	BGkZvbTLK8FSaPApKHmQ5Pc80Pk/MYgAcd5BoZ1A7yYFgT+hAMtgvUb01fcETFsFtIySQ1712yI
	OcuFaILnjOz+1fd8/cZ3WgfXvquIYiKknmB0D0l5ekVPyalTkdhJ6zt/DIobapSVLmn2VhfdUGs
	a7RzlJV/rGppvvlqCurvgwOiITgfs5YQFgtncYPv79vCbZsn/M0IonoUx11aN9BiTOiI8WrHtzk
	QmX0TB8hsk4UqczN0QgRsRsv3lVzshNLlJEmwm8rOZq7H4fbzFjH5XhEuxd2v4wqqrox1ToE6e8
	UR6Vb1S2eqPQ9yGTD6sC1iuUb7V1tVUI4vxAzG0lEtUNBxS+YPFCpyiHgEZ0wwGYA8wb1gqOTMC
	XVi2SLdkgCYGDNOVQWhST/13skM0ZhudmnRKf33ntbTfvEKnGw/p9RYcYMLUTsF/AuBhdrIfY11
	ixVyM7hoTMs5wT34p3ykUAps8TYTOvnSOoAqeOerNuxcXDRyi5x5LVFnWqwwAvWqzH0W5O91LF0
	lP/ktmpDGc2rHpUObXohbliLizfOcqDcrpW59NlwNN/A==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr3927116eec.2.1796416100048;
        Fri, 04 Dec 2026 12:28:20 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm11312791eec.19.2026.12.04.12.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:28:19 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: akshatrawat095@gmail.com
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-iio@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: rockchip_saradc: disable vref on resume failure
Date: Sat,  5 Dec 2026 01:58:07 +0530
Message-ID: <20261204202812.1049983-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204111238.425-1-akshatrawat095@gmail.com>
References: <20261204111238.425-1-akshatrawat095@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_122830_922929_6035732D 
X-CRM114-Status: GOOD (  13.78  )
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

On Fri, Dec 04, 2026 at 11:12:37AM +0000, Akshat Rawat wrote:
> In rockchip_saradc_resume(), info->vref is enabled before preparing and
> enabling info->pclk and info->clk. If enabling either clock fails, the
> error paths return without disabling info->vref, leaving its enable
> count unbalanced.

I'm not sure the count is unbalanced today. probe() doesn't release
vref or the clocks in a remove() callback; it hands them to devm:
vref to devm_add_action_or_reset(rockchip_saradc_regulator_disable)
and the clocks to devm_clk_get_enabled(). So with the current code,
after a failed resume:

  probe:          vref enabled (1)
  suspend:        vref disabled (0)
  resume:         vref enabled (1), pclk fails, return
  unbind (devm):  regulator_disable() -> 0, balanced

With this patch the error path drops vref to 0, and the devm action
then disables it a second time on unbind, which the regulator core
warns about as an unbalanced disable. pclk already behaves like this
since 560c6b914c6e ("iio: adc: rockchip_saradc: fix missing
clk_disable_unprepare() on error in rockchip_saradc_resume"), which
predates the devm_clk_get_enabled() conversion. A following suspend
would likewise disable all three again.

So whether resume should unwind at all here seems to be a question of
what state the driver assumes after a failed resume. Jonathan, do you
have a preference? If unwinding is wanted, I think the commit message
should say that it trades the leftover enable for a double disable at
unbind (or the devm teardown would need to know resume failed).

