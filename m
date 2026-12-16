Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DA3606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IXg2FEGb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yf7saH7Jf1lpgjm1dkk5CoEzuj/1nT3jN+v1cGKQTDA=; b=IXg2FEGb1B/K6o
	ypbWz15dbX0E3JXkPZS6IxRTkzi+afoEgOqMoO9v/5euoDTqdjvU6GajDO0U/gWGei3lM3OOzS8g6
	UxDpiob3xp6b4iEw2FqytyNZeLFSVjsuh+pBy/MQtrcHkLYyYiNg6q4kMMkiW2xZm7bBrVZCh4ppK
	XQfEmbinrrhXnieX61GA8Md7eLzD/sFeGeAVMaDqZmJ1d3a4Frdbt7plSqkrMmDj/mDdvZovaXg/g
	iNHthO5zt4QD6jwefdT5rzsw66EGQADUkge6VdKJKYez4R11Me0mqSJkah4aFzRzjSu+3spT74j0m
	DUbga/zvG9sV17HOhW+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrED-0000000EDsi-0cG1;
	Wed, 16 Dec 2026 15:47:41 +0000
Received: from mail-wr1-f44.google.com ([209.85.221.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrE3-0000000EDrF-1fWr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:47:36 +0000
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491846221ffso1522656f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 07:47:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436049; x=1798040849;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yf7saH7Jf1lpgjm1dkk5CoEzuj/1nT3jN+v1cGKQTDA=;
        b=u6cZTnzOl3fQE3+ODNnsMRPqa4MiZmBXn6HAsRz8a8axVlPfVUQIMWwaWCI2Q8UsJ8
         uoqISrkeH5BDfw+pGHVH3wBztCWOzy0HV3mezAZZuD6wfcpWb1mVAlmT7rqbIWTl6iQc
         23KI6z1LrDMWk8pWQ6+R7dHjJNK4F93IDyHdrNOLS5ZO9knuukFSgtYvjgrhHXtsYbE+
         V3xAvGOCrzLzJlawcztnihdvZVlRsMPIpLp3jA5R+Ol0gwrkPd9p6/8z9ieTCbcrB/IV
         6MfcCf5nV12zwng357JgH/Lt2ABK99mOCmD5jv59jIXGKmlNECfLRW+T51fVDUdnHFSI
         fvjg==
X-Forwarded-Encrypted: i=1; AL+hErH/I/cL6ylread3aztUeZie/yJYlZLPsBGX7A1yYcmiYMC8MQYX3dNhG8x8xYhtBQu+VLmopZzot9CdblAeey2y@lists.infradead.org
X-Gm-Message-State: AB4q+uEhbU21aCnXDnXVkcEEqJz2Fa3wi8yxiMCslSrhgLPMncczr0nq
	TTXWrYrUArCNu2IzP/JFXQjDpNjALWJEEggpd5YkewiBmghjsfcgrYDQ
X-Gm-Gg: AZFdTZfP3Coyzhbs25cRQHfFlMe1VS4E8W+1O7jSXUFRD8b337vJfaojpI1RdrGViFe
	IVOjTeddjbAZ+MghS2qcLX1hla23J5F/4QYQQPWaTbzBhECHwBDDE20TPIj7YEZqVmoVtDLmmRP
	VfZ4J01kN1cATTXS+D3wIsEIOV/L0m0OI5B0KPFWuwRCVaEp2ghpRRt/vlfMgeTmaKFoNjb5P0h
	qZqqvq9TDnp4BSKMFtBtx9W5LhBsS6W/FGjebH5WJy0U+r/+9um/dwuGR31o+7EqhBilUi4EFtN
	fZSdUL75s9PmNKS7uB9l4tc/1Ytb7GtZ9QGFPm1S8JH9+s8aSNr2u9RFl2Oz0kZJd4y0R4FjgKA
	Q1e+lJdhz+wScN6pXqHBrG3cpoDdqoebQciTO5413GbWcVaMXkRNaX3naBQZQtSqlC9SOC7VXFe
	pHhR2gK7jch0k5Svj9D5TJp3vyC5e1nALThqllWh5ChuIim3jyQOiwtyDXI+y2D8Bc3oQDXquJW
	cl4ko23lAY6cx6ipdXOD/h34S+1gdvYjvIaelsvIXzB9Z+d4s7YTKyjf1TSkfAea1lWD2YABjKF
	ai+Z6gpEqDhtpQFuk1GVaBFyyvY3ZpjoEgtmiRSD0KOKM8v4IZlgQZHpQ8zTiiJOPn+FEybW5VV
	2oPhCx8jNRQQ2+I2+X0OBo5r+QXovsb+IKcwOyvyX5Y9eG9DoFEvlvWrjE161rlr20SE=
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ea5bc73449mr6258038f8f.11.1797436049390;
        Wed, 16 Dec 2026 07:47:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm6830402f8f.36.2026.12.16.07.47.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:28 -0800 (PST)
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
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate and determine_rate support
Date: Wed, 16 Dec 2026 15:47:27 +0000
Message-ID: <20261216154727.1485022-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr> <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074735_218591_14B5FF5C 
X-CRM114-Status: GOOD (  13.02  )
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

Hi Ronald,

On 12/12/26 21:45, Ronald Claveau wrote:
> Add a `preset` parameter to `struct meson_vid_pll_div_data` and implement
> `determine_rate()` and `set_rate()` callbacks to allow changing the
> divider ratio at runtime. Export the new `meson_vid_pll_div_ops`
> under the `CLK_MESON` namespace.

The T7 needs the same ops for its HDMI video PLL divider, which has the
same val, preset and sel fields as on GXBB. I wrote a similar patch for
my T7 display RFC [1]. I will drop mine and use yours.

Two comments from my version:
- recalc_rate() rounds up (DIV_ROUND_UP_ULL), but determine_rate() and
  meson_vid_pll_div_get_div() round to the closest. As sashiko noted,
  the two can differ by 1 Hz, and then set_rate() finds no exact match
  and returns -EINVAL. Using the same rounding as recalc_rate() in all
  three callbacks avoids it. Mine did that.
- In this version g12a_vid_pll_div still uses meson_vid_pll_div_ro_ops
  (sashiko pointed at it on 13/18). I have a VIM3 (G12B) and can test
  the next version there, and on the T7.

Could you send the clock patches (01-10) as their own non-RFC series?
The T7 clock series would depend on them, and it would not need to wait
for the DRM part.

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/

Thanks,
Lucas

