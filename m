Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F48606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j6zpYI7y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UA8FkxdgjWvM1KVaOTUKbcBEtY5RYeS7KgbHAgt4458=; b=j6zpYI7ypaYFDB
	f4V8M1H7zbbetWwUTaJlHcRJqPMO2N5HTygfdhJTT7aqOtC0EGG1+80Ng1lpaUpWjLPqr2GYFvHZL
	8SNNn1MeBls4A/I1rcvy2abq7bpvuP6vMk9Rb9h/qpdBKCV2nTxMTzt1B8z6rjRz5fsUS9sKerXMe
	Sva6036vdgR6awL707pVtqwzSGLJG4MfQEWS+GTCe1tIUf1U5WtmYa56DwYEoBRJ22pWGyqLJzu2J
	fC9FyX0SsC88hMBaL8ZbXUvxi8v3Sdj6A2jXowndwxy5oZKyIO8WMZSg0A8JzvxVoO3NTyYzIHk9E
	V/E5LEF3Y/iN+WM4IeSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqlU-00000004VMC-459S;
	Sat, 19 Dec 2026 09:30:09 +0000
Received: from mail-wr1-f41.google.com ([209.85.221.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqlM-00000004VIO-1K3g
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 09:30:01 +0000
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef23c94113so90503f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 01:29:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672598; x=1798277398;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UA8FkxdgjWvM1KVaOTUKbcBEtY5RYeS7KgbHAgt4458=;
        b=c9kzdLYK9kTbie8N7O+nWIO6wZKtx9jVngANNrp3VE3RmLBcEF7ZcUNFj38bORfPYz
         e1XDZH2NwRRE39ZBd6TGc+D8pMfPPuEE4pG0Q2m4l6hFPjnWN/ww2T2WzN6JeHXKO1Ai
         TShZW0prJqNj0BBg85Luka1r2Dp5hrHzJfNZj3g9u6jwB2MgaU+urzKHlriYv1lwKnyi
         GioqACUTJtfG/GzR7Lo2RLsaQusPGPAJS1N0a6jAFaHwLATLBbGf4R7jMg8vKHXAH0I6
         SJXZjn7Cg+POGy/Oy09k69stTqfsfCNLcaYTdKRUVch4wezNsyr611KQyQH7f1SiqYe1
         m9ZA==
X-Forwarded-Encrypted: i=1; AL+hErHQam0lf2vwImln9bGfF6gVAUku5u9xkW+6/LP6fTmkWHE5hZVqNDpWo5amZ4sp0zpu7ug2IpnispQGsrbjcyN4@lists.infradead.org
X-Gm-Message-State: AB4q+uE5HpSOU5YEkUQWEmNsUf+td/tNBJbSFupiyenpGJCgo3XwVPSI
	wV6amubud90JYvdeACZJaB2F0pEcqq1IBuay2NKhc0pleDCg0d0yRJqO
X-Gm-Gg: AZFdTZdbayMjta8aQwrqKUcMjwPLnBZCsz+Z/j9iDVdokz9Y8c1yjHm0/kGxOnH9pj7
	es3n/rORzv3uVoWtaaSXfU5ZItko3kEDpionV1Jo+4PeHPkQQhyosfWChWL7v17I1WyHrzCa/65
	mQ9QHs5wnchbTyE7whEOwXagX6WTbY9pNxmrkNDF8uRwHZbyzomdzRJTX5K1v9cSpLnpGb57jIw
	lTFXLXEZQKb1gzIw3KdfJ85B8FwXFQHUlGMhJfKpRwg8zdxsJyVfVDB6DJ/3e1Png1MN7X4qq9h
	b+WxNGFnZK2/CMGDjVppCb1Fu9/+pjqr7Ug605DTFeXUMryhbzsvYW1EW5aKU2qVB4JDs3pzjiq
	88x8/JHVRPPjNW3ZygbdR0IKG6SkP3q4t+e9JmToYfxs85040Lfum4idC7RtRNSygGrxJqWqX9O
	2aOmUCQddwHsIEuCCQvCby3Q9vX+MfZXuFN7BLaZlq5919b/osU2OT0R+zjCwYVLHUuI8HHuHF0
	DFv36qNc9UA1qcoQzGE328YGlaMw+yOhco4j8at0OKo4S15JyHDSW+int98jK6g8Y7S++r+oFRK
	HfOYmSNZurryOSFiXw4f6u3R7TzawRdqunRYeySAM2nIOuGgZ79ckZy2TaABpoKrONERHwGhLMQ
	x+TsaWTNP9jAIQ9Y0KFhCRB2UCo6uGh+xIBLfhIHgGQ96/Q==
X-Received: by 2002:a5d:5f4e:0:b0:4e0:24a1:6428 with SMTP id ffacd0b85a97d-4ee5383e049mr4904386f8f.26.1797672598331;
        Sat, 19 Dec 2026 01:29:58 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm2595105f8f.31.2026.12.19.01.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:29:57 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Chuan Liu <chuan.liu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v3 11/11] clk: meson: g12a: enable rate setting for vid_pll_div
Date: Sat, 19 Dec 2026 09:29:54 +0000
Message-ID: <20261219092954.916158-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr> <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_013000_380453_78B4DFE5 
X-CRM114-Status: GOOD (  14.74  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 17/12/26 19:24, Ronald Claveau wrote:
> Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
> disabled and its "hdmi_pll" parent is enabled.

I tested v3 on a Khadas VIM3 (G12B, A311D), on a4b9f7723cd9 with
Jian's meson_refactor_n v4. DRM_MESON is built in, and the monitor runs
1920x1080@60 (pixel clock 154.19 MHz).

With this patch the screen goes black at boot. It is the High item
from sashiko: at "clk: Disabling unused clocks", CLK_OPS_PARENT_ENABLE
on vid_pll_div makes the core enable and then disable the hdmi_pll
chain. The enable does nothing, because the PLL already runs. The
disable drops the count to 0, and meson_clk_pll_disable() puts the PLL
in reset. CLK_IGNORE_UNUSED on hdmi_pll_dco does not stop this.

What I see:
- One second after the unused clocks are disabled:
  "[CRTC:44:meson_crtc] vblank wait timed out", then "flip_done timed
  out" every 10 s. User space comes up after about 9 minutes.
- clk-measure: encp, enci, hdmi_tx_pixel and vid_pll_div_out read 0 Hz.
- clk_summary: hdmi_pll_dco hardware enable is N.

With clk_ignore_unused, the picture stays. With only
CLK_OPS_PARENT_ENABLE removed from g12a_vid_pll_div, the picture also
stays, hdmi_pll_dco stays enabled, and encp measures 154.19 MHz.

I think it depends on the order. Here the DRM driver sets the mode
before the unused clocks are disabled. If meson-drm is a module, it
programs the PLL again after that, which may be why it works on your
VIM1. 06/11 adds the same flag to gxbb_vid_pll_div, so GXBB/GXL with
DRM_MESON=y may show the same. I have no GX board to check.

vid_pll_div has no gate, so the parent enable/disable during the
unused walk does nothing useful for it. If the flag is needed for the
set_rate sequence, maybe the parent can be enabled only there, until
the DRM driver holds a reference on the clock.

Also from sashiko: the commit message says gxbb_vid_pll_div, but this
patch changes g12a_vid_pll_div.

About the DRM part you dropped from v3: Neil suggested that my T7
display series should follow your work. Do you plan to post the
meson_vclk.c conversion as its own series? I would like to base on it,
and I can test it on the VIM3.

Thanks,
Lucas

