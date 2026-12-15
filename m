Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21963606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y1palfrW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySn1qrVI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=; b=y1palfrWtHVkcL
	P7fxLwBZSNwaEgH6Bm/a7NJC9EjCtdfILqWbQQmyahS7kA/ld4/JjusThEZYBRFec3S5NoOVg3wRR
	4GXIg+Sa4hMMTkZY32tJnhW4Cqb//j3o3yDquCM8ug/mAIIhtIcUAaCG3CkMWDLdP+/X9tkewDYBW
	SSpSnyfuNRP9jfZLCmokjHcwAWUVZuFCgeHTGfy5Gj6h1OvfcK7AgQSeFDSUbZU/L9Q5JxRkc1V6Y
	sBiMcXI4NJp1S9JvCvHwPUS0u3PGVMfSvGFP/CcFXzZae+NANbdTtZUAYte21LWImwaylvolmhapL
	7Fpu1E8PyrsaE97HjRgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPwH-0000000ABdJ-1dkw;
	Tue, 15 Dec 2026 10:39:21 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPwE-0000000ABcY-48Xi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:39:20 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5570605e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331157; x=1797935957; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
        b=ySn1qrVIXSCf0u8pKpzVLq2snHF5VmAINiNlDZY2x292/zPmMvlOijYXKLs5B0+rBm
         TLrgDaJKIZRwB94YWNrccHGJWMSRMZQ43wiPJOVX1J2NeoSHCDVTxZIFPjaf6KGAq4Ie
         JDO6KhlbOK0AbeVq9kduTXkXao348/wrmHNJW5faSLOJGHpMMgdgU0wcRdbxgNUE6fRz
         zY5aiB8yIatK4J0rPn9uIupS8eLwpSUSl8rlTj9g5d2ejAqu/j2UNJbSzMmd/KyPS7gb
         PNOxOMmm44eYGIcaGt6+Cz5/sXVs9Yk1649Sq4t3G/mBvB69AuY2AQJEP/aTaFT4Z0/H
         Z9GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331157; x=1797935957;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
        b=GmAEPqO4ic5UBBmG9j6fnBtgIJNRMb4e7mQy98VPDkEe2goqMvgngD68O7aRDgQWxF
         +t1zFTcXgK4hHHKLddxvf5AJq3eq/yqtGFbi86Uxmx7Wakb9oy8JKJPmtH4HC7HTOkY2
         S/wA7ntdtrHibxhpmQVppXSjXzo/8McIvpUvUycyG497ffqy4+EqGPUO2vfGsr5IR8jB
         1g7g1KGe+p5iRTnSLPX5RqW3/8XmDAJGq2qHQVhqIp7JjICowr7faw5eBY/9y6IToitz
         hpVprvoZ16+eQlC/CXvv0mv1//k6RnU+pty9XYStuB/vBovdkTGy1tnCjRBndvIOxcwa
         K1YA==
X-Forwarded-Encrypted: i=1; AL+hErFDYNjZsXICq6A3lJleDQByV/QB9LGAfDhZh13ByXZchIxLII5djM2WtUuWqFrJ5idXDfqcTXH2Z1MqF+mf45Wd@lists.infradead.org
X-Gm-Message-State: APuU4Z9eYTRR84QRpb35qx25m4Z9A/eWWb6LGuCm4MDkvwVsRRGfxUMK
	NNkBQLWdPXafYpW6w1s5xUJsXKMKU4bX2TgaU4ZWXbh5iED+BdsUeus=
X-Gm-Gg: AZFdTZfJm9QOPc32lgFgpoKLUCTDdiHm8UirHRMVe8UMXltQn4qYmrCJkIBRLAj9ITU
	D7hzoR+UlO7gTufnq4/7p6BagEx0F3BOQa74dWU8/ixwtSY0csIdE32mb/r/9v+dHNmFQ14JtQ4
	NmcS3WsqQesPtAwpH8dMzvXBe2ZBXU2IzVlz0myQzmc22gzzV6pjPrH3HYWZm7uTbAqsVq9RYUk
	X+liUVtHmA3Dv0fD7UrFuZWjjI27Zh3oqqJGLOA5Ddvp62NDI4Rstk4/iYETuj78/r778LACW35
	TO80Rvmn3sp0leUYqrxGdKgNQibRBm3wE5j82fslvHMQuScGOu/4ULjPF7DnfUZwUVYgtFGLQYD
	7hEoIChjrW+1bEhl9bUG+fCmyt8dmJV5Rs1Hac175xR3XiYoIwLvC4mYzs23Wsspg65TM66LWD8
	KhZFhqDlQjpY8S8AFAepqhUf18EoybU1CM7CfhX3krUGnEoVXpZXDLWrIEDgEtsgIMAeradpxAi
	jdzF1ZdwXV7VPgmd6zXrvFWCO2bAHvHkQ0g+vLwbwF0EjIguVkgkZJdV5AmnR7GPk5r2DvUuWF5
	R/9XGPtRCnmzxQsVQXaCCV2PMFtKf514revoHdn9wK8mg9Mx7b7vHbkDRIqb58YMUF/ycr8S9Tp
	BfhC2Jmc1SUvLeUXygvw67uXnCgW8SUcds862/C6Y
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr166083515e9.35.1797331156916;
        Tue, 15 Dec 2026 02:39:16 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it. [94.89.17.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm72021595e9.7.2026.12.15.02.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:39:16 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	heiko@sntech.de,
	jernej.skrabec@gmail.com,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	robh@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de,
	u.kleine-koenig@baylibre.com
Subject: Re: [PATCH v2 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Tue, 15 Dec 2026 11:39:13 +0100
Message-ID: <20261215103913.10914-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com> <20261214183334.133780-3-gianfranco.mariotti94@gmail.com> <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023919_101895_5465F07D 
X-CRM114-Status: GOOD (  18.70  )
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

Hi Chaoyi,

On Tue, Dec 15, 2026 at 02:30:12PM +0800, Chaoyi Chen wrote:
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 1);
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> > +	usleep_range(10000, 11000);
> > +
>
> Wrap this code with if (r628->reset_gpio) {}

Makes sense, that also avoids the 40 ms delay when reset-gpios is not
present.

> > +static void rk628_cru_init(struct rk628 *rk628)
> > +{
> > +	unsigned int val = 0;
> > +	bool mcu_mode;
> > +
> > +	regmap_read(rk628->regmap, GRF_SYSTEM_STATUS0, &val);
> > +	mcu_mode = !(val & I2C_ONLY_FLAG);
>
> The mcu_mode is very likely 0? In this case, no additional read is needed.

True, when driven from Linux over I2C it is always in I2C-only mode, so
I'll drop the GRF_SYSTEM_STATUS0 read and just check rk628->version.

> > +	if (rk628->version != RK628D_VERSION)
> > +		return 0;
> > +
> > +	if (adj->clock <= 0)
> > +		return -EINVAL;
> > +
>
> Do we really need this check? It seems no one does that.

Agreed, mode_valid() already checks the clock range so I'll drop it.

> > +static void rk628_bridge_atomic_disable(struct drm_bridge *bridge,
> > +					struct drm_atomic_commit *state)
> > +{
> > +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> > +
> > +	if (!rk628->powered)
> > +		return;
> > +
> > +	rk628_lvds_disable(rk628);
> > +	regmap_write(rk628->regmap, GRF_SCALER_CON0, SCL_EN(0));
>
> I think it's rk628_post_process_disable()? Add a simple helper inline
> function for it?
>
> > +	regmap_update_bits(rk628->regmap, HDMI_RX_DMI_DISABLE_IF,
> > +			   VID_ENABLE_MASK, VID_ENABLE(0));
>
> And rk628_hdmirx_disable()?

Will add both helpers in v3.

Thanks,
Gianfranco

