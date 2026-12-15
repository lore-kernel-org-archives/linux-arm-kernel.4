Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6DA606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B4sJnmxl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=NsSC5NYP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HG6O9oo5a0vUc1BXxPKHQKJuMkFBNEKFZDrpP93Xf9E=; b=B4sJnmxluIO2jx
	IknKO1e8A2y7xVG7ppZ95MAGoQoa84f0citqOPzr5W42taz1/PXO/y5/6DFnHcSUcJuSot84epFJ/
	dWnjxD8kvF3zAi6j60TkYg0FuzFS3H6mOLxajlJx17S1f2lCOkcCPQQtzXgiYDTCq2q6mYEQlxmaL
	vNgxbmGu0dZm6kewBfQvT65lf8/hTVi0zRhiRsivy8DcjMlJ89Tr+OWSAhdwcG03xg0TND7kVi3FH
	WBx2e6pVYdZNv/GR/wKAXhvjVKrhtMp2xvZ8859xuXT5LBFa4lt4KHYID5LOqREM95ywlwK/3lSbD
	IoeNkNC/REvl6oc5ym5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWNl-0000000BHMk-3xV1;
	Tue, 15 Dec 2026 17:32:12 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWNj-0000000BHLr-07X2;
	Tue, 15 Dec 2026 17:32:08 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797355921; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=N541/C3wjC6hG3oy3Bk8fyPysXsyWUzO0YQlJD0mA2BEMZp3CHkCQr9AXH57S4l8GmcDGwoZa3UIMYAU/MLW7KoE+oPM0JB8GvbHLVt6+hEUHxr7ww54Ks4lwPoX4yA2vl79/RpZIr2QfjELeqwPevWzvLDIsL79DdmzmsyRnC8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797355921; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=HG6O9oo5a0vUc1BXxPKHQKJuMkFBNEKFZDrpP93Xf9E=; 
	b=iLMGBYUxbpgu8yUdWKGIKbcgSrQXi07/j9DOvk1F41eJ/bN2deYkAegCewqZBgZ8VZoewP409p32cB42+xPyswzt9iyfWq/XnbCdTkNdGLT1wZ+kn/wlP0tDWJfiljOjRJGt/sr4+ZnK78K4IqK/8oEbwM7Q77afsd+gqae1Omo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=NsSC5NYPJGyjK/zLBHPj+JxDu/vv7GxEEqqn+jpNM3d1q8/4eo/QI0fnBrfvkhxqkeQKZ+SE8nEGNkoXLIUg+EeYykJt+lXnEFl4O47ByOud4ZkMu+ddxpaSyq4/wfEgkUofYM5Mg2MWrTy2mVmB54nFfWLUdj/cMelzRqXF3Mk=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=HG6O9oo5a0vUc1BXxPKHQKJuMkFBNEKFZDrpP93Xf9E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797355918987347.60517450265036;
	Tue, 15 Dec 2026 18:31:58 +0100 (CET)
Date: Tue, 15 Dec 2026 19:31:57 +0200
From: Igor Velkov <iav@iav.lv>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: iav@iav.lv, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
Message-ID: <20261215-192809-re-730f2d8b@iav.lv>
In-Reply-To: <ayEqawwE_zKpjMEK@monoceros>
References: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv> <ayEqawwE_zKpjMEK@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_093207_393258_22308649 
X-CRM114-Status: UNSURE (   7.15  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 13:01 +0100, Uwe Kleine-König wrote:
> My expectation is that the consumer disables the PWM on suspend and
> reconfigures it at resume.

pwm-fan does that: pwm_fan_suspend() applies enabled = false,
pwm_fan_resume() calls set_pwm() with the saved value.

> To come back to your issue: What is the pwm consumer in your case?

pwm-fan on pwm_cd channel B. The fan still stays stopped after the
restore, because the lost bits are the channel clock: gate (bit 23) and
mux (bits 7:6) of REG_MISC_AB. meson_pwm_request() enables that clock
once, and only .free() disables it, so the gate is never enabled again;
.write_waveform() skips clk_set_rate() because the cached rate is
unchanged, so the mux is not written either. After the restore REG_MISC_AB reads 0x00000002
(PWM_B_EN only); writing 0x008000c2 back starts the fan.

The other consumer on this board is pwm-regulator for VDDCPU on
pwm_AO_cd; it has no suspend/resume callbacks.

Igor

