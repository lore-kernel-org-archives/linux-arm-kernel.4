Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E46606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u6iMa4Cu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=; b=u6iMa4CuWssRdS
	EOI20QT8EdsCWnbMoPdVlo/5COZdD3W6pr/MSDIE0hq9Z60CafWvwV/3BVLXfUd2PGaM9XX0WEpYl
	NK7cC5MFb5nNhkUGGWLqXaCe4pr8vI3VJTWmXKQrOMV7/zZOo0bE6PlITDn02gjNGnYt+jd9HhemM
	/ITGKS9e6Avz1Ew/HqFVDI/zzPPNSq+Sp5QGyBZ7SaD9LFD4C/XmuVPKE/IrGNQCSzq/TDeouB6na
	+DWszGNER3w1S51nw7D07joD1wlCQ3OZQSAPxmu+Gsy4JiOo33R/u7jBJpTUCv+uWDhdlvYxwWjEb
	yEQ5AJIeaZoy473B9NTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrDa-0000000EDlM-254F;
	Wed, 16 Dec 2026 15:47:02 +0000
Received: from mail-wr1-f48.google.com ([209.85.221.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrDT-0000000EDjZ-1l2A
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:46:57 +0000
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso132753f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 07:46:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436013; x=1798040813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
        b=YOi9LXbsqeHxmFvy22PzO7cJH9brQQScTJ56k4XI7weLaPZFBFyXgN5hPhNS3rjprg
         ERZRNojlKGI+wR4ODA0/rMkZQSMZ5SjsjBgkYqy7i/hpcYPlLpwGbB23rzEwnWLlh9b4
         b6XJWQ77bJ1f5IWGGa5GRdgkc2pXnU6wfPk94Y0XD7bwuuMZzqflguCq0UIEDzZKtuaf
         0iDLydnO6iI08d1Tbuo21hOyLeauwVHDem/yLtABb4sUm2oejHLd+d95aIANGIK2h3VN
         mFkSmLDHIMblq/dPiIrS+wr92yNv4wGkwb29fPBEJ15Rpfc3RiKjzcTDonN/S6EQnNcF
         9H0A==
X-Forwarded-Encrypted: i=1; AL+hErGjorbS+KQV6RhK+dZ4+urrNiY0CtgNq31mplSMTiu965t308Nt5N25wFS/N5LxTv37H6X8b4U8Amps8S44Dxuy@lists.infradead.org
X-Gm-Message-State: AB4q+uEk0laGdaAGhOdDrg5M0ikMSvDACyJYPM/86TLmQGuAptNqO6Eb
	ML7SP+572PkfaVA4WhOJFMaVAXONow5j/m9U7fFgcvuT4rmUajfvSg9w
X-Gm-Gg: AZFdTZfEtMwvYiyEhel+5SFR5Y2BnJJh92SoTFuejZ50cKmBEwgsuBaJ7aOAIhqyK31
	YzsmtpJ4Yhov5AOCNKgJ6s03ERRrofxkIh06cjctx3oKTbrec+pELq6LKxNKiVlbpsc2Axfte5A
	J/lVexZO5mvuE/uD5Cx5f7JfGMvV65uEBW3WBd/kvYRGot/hvxf2xz30vqgyrcPYl3AhJOnocQs
	xzfueWrwSoyvcB3GRGXfSLd0Cn1I8UcK8Uv3qRyawAzXrQlgYXgxSiKCH7n0e52ilQEJCxhUGcY
	BhopqECqnbsG6ocEGdfPRlZIW/ab5FMJqMzOvm2Xc1jFy235DxWvzG+px7FQTyNHzNq3t2vYBx/
	WD0uWbFlUxgAeCCo9Q+N1AIIYGI5Rjdd5xvATuDLyaB53HG68gIeYLM4Pd5Cj/6/oHlI/dNDheb
	MGQTx7C/s73+EO3HKV7kUWLeDMa9Iz7RcQ8ZdivUd7FavaqzjUzEnC2XJ+aCMUJXxy1X06o7sJk
	gq7MN50haQh/DpU7mOZPPNzpDZuY6VHCmXuf2ps5rGloTBVxZIUDSmCG9LRTVkxKNWWd1ik7aIz
	aQwkOMNp4PyEueHvPc7wIlKYyqIWqbzjctKyHhNk7uafe+k+BZCbNbmu8WQCzdOQ0dzkzIPgujt
	Zo1euVURPQn8WWXdpoPY3yFNumNUCtj/5HlxU0IUDpaLRCQ==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr766742f8f.19.1797436013376;
        Wed, 16 Dec 2026 07:46:53 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm6251570f8f.28.2026.12.16.07.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:46:52 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali GPU
Date: Wed, 16 Dec 2026 15:46:50 +0000
Message-ID: <20261216154650.1406363-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
References: <20261213100421.907799-1-tanure@linux.com> <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074655_473717_F46CB1CF 
X-CRM114-Status: GOOD (  17.62  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

On 12/14/26 09:51, Neil Armstrong wrote:
> It would be better to reuse the current drm/meson by making it more
> modular, try to move the current GX/G12 code into callbacks and implement
> the T7 with this.

OK, I will do that. I compared the registers: of the 81 VPU registers in
the T7 driver that meson_registers.h also defines, 79 have the same
address as on G12A. Only the two OSD scaler control registers moved. So
most of the T7 VPU code is already in drm/meson, and the T7 part becomes
small: the encoder routing through the secure monitor, the per-OSD
colour matrix, the OSD blend and scaler setup, and the video clocks
through CCF.

My plan:
1. A refactor with no functional change: a per-SoC ops structure in the
   match data replaces the meson_vpu_is_compatible() checks in the
   plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
   (G12B). I have no GX board, so I would need help to test GXBB, GXL
   and GXM.
2. T7 VPU support as one more set of callbacks.

I would base this on Ronald's CCF series, because it also changes
meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
should I wait until it is merged?

> Separate nodes, as today for GX/G12.

OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
(DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
node. The HDMI PLL and video clock setup stays on the VPU side, as
meson_encoder_hdmi does today.

Other changes for the next version:
- The T7 HDMI TX PHY has its own register block in the analog control
  area, accessed by MMIO, so I would keep it as a separate PHY driver.
  If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
  series lands, I can move it there.
- The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
  their own series. My vid-pll-div patch does the same as Ronald's
  03/18, so I drop it and use his.
- The cursor plane comes later, as a separate patch.

Thanks,
Lucas

