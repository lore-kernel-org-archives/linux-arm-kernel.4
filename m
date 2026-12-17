Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE87606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AWyIVnkS;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=co+XTpRY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=; b=AWyIVnkS8iKOt9
	5URIfqCnx1lea73C+2VulcINMWwEZrzCm6wZ75Gh+lq9SCHfqQsqZlC1j0AKhkyc/8en1WqAMQBnj
	Ins9cvnOn7RntwGzuyFIMvdKNo3INo5BSzLN+p4AhzD1galpQyxYlRvlwwx5nnbL+PtkhzyRxaHER
	J+AU0jZnzP9aOPTvTDNtTPLV73dXxcJsOUtFs7+JFdSzn0Wl2RtELvrTCv38+wZaAq+V+mtr2Jzsg
	CZVnuaqDGLEfJ7DnTZlHtFlodlK7++F1uRJiEXJXWlP+DI0AP6XPXWxBg8nUR1FgXkCwFVNkMibmt
	Y066UVh6veS0yaaDi/rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK6R-00000000e5c-3Gkl;
	Thu, 17 Dec 2026 22:37:35 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK6P-00000000e58-0qGG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:37:34 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c55abbe80d3so216491166b.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797547051; x=1798151851; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
        b=co+XTpRYeGNmrdHWvlAGR89vAItefwwYQt1TOl/27F2T/Wu2ygDiTVxkUzfSFBemZx
         VYc50Y0YwUz1/oc+DnN6mtLmvqCQCuuaHXvjpklxIR3hKvIkbHRPrQSIof/RCtmDYSUs
         /8PTzPnDllI/2ess8++LH7SIXdYR9OmUgwB6s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547051; x=1798151851;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
        b=vQ7Qv9YfSiQtlYSzM/oNK6dATW6AYgezpYYcsUmpn+4fDLTWDMWho+ApInhRXLs2rN
         4joFeJNtjTxRVa9mmkLOZv6YqY7QqUgQ1HP3qJC+HhQAjog7TzqsE+ZMv+BE2I7L2puB
         B4qKbBAGbJ1zNnzWDuoxbRBscLtAd2Az82D28q/mzsWZ1OLspCorL2EmhDknYAjxaBsa
         PimHLMA54vRqx+H6jqavPVHCg3liD5J3Ksu7fZsktDCZlh/KYdt6vcWtSDt/CnEVN5fK
         MiuowAp+crKK7kUfwe03aK/WIdfIsPBEF+oXclVpf5g2IVb9cusZ9unGCZV3LNH6S+ww
         1L/A==
X-Forwarded-Encrypted: i=1; AL+hErFihBepvM4MWBbYq9qZI35/ECZFiLKa+O7uGyTBdEFr5i8apWV6q+SLD1X/UKjECbmKNjsYKSoB4BZDrc1cLgli@lists.infradead.org
X-Gm-Message-State: AB4q+uEMR7Ec+oFjRWZnw84IhyFXFMoYv5FgsgltKMTRDENmubvMska5
	Cx3c5VoQxwubPb+nbq88GfzkT+lh1okSDAf1YqFZSvODeFo1JzWfRQCvkrfnNmmGPAyDo/7y3Li
	6+/RZDA==
X-Gm-Gg: AZFdTZeI2By1/oDZZvqzWbzsYRQLntJ68+6PsJTNdjrz6YitDDCzEaiaZgEI8D2uk3s
	NkvRerzcNFbNE4ipUatc4eEcHJ8K6NMyoxWut8Lg+CICMf1SipMsFmn+vw8DldG0D5Ry97braeV
	iB2yGQnTLOwUxhtFdSe5W91YVO+KptY2xan0Mlm42HQMSVQwvN5vVfnZ3AYpTZNDXmXUU0FxpYI
	V7z3CKbPlmYGnjRIxgY/Yv04vLlCNrdXbsU6Ev1+tIoQXxmCO0aR5WooI6RprcqaBU1KjRAr8V8
	R2HPiDRCrddyyW2PVvEuVSuGoFvOLQwT8RQn1fU7Crx5tcTSZC8pFcoXG5dvhyjGT4WunW5kV0F
	+t0GK4UB3NvSrp4cj6kKwM4ZDNKQpo7j5zeeEcMC+IU2W6I642sRl8ISXQ+gwbzeUsO1ZV9XJsz
	QcxdsxjnFNQfORfErcg3nkNmR9LXThu3nGpTUtRseHWoX68ZljfUWYu/sgslPEPy/m7UtR9P2CI
	mX/dGG0XCgxHBTMlDtx+ssdOvxOR4hZ0VAS/LBT0/4Rsk0tKSo/rT3qQambtc/zQ1IN494CSJws
	pjp4c6YC28peNzmv+IMr4hcExFbcAL5SJZ8F0kSzK+cOsbVF+8+nj755RePOlxEsSGqyGmmd1gm
	lrPtX3cnYTQ7aoerJV7TXAC5eL+1/I6+Kq10=
X-Received: by 2002:a17:907:2dac:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c56a35c6ae0mr231946666b.18.1797547050615;
        Thu, 17 Dec 2026 14:37:30 -0800 (PST)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com. [209.85.221.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f16683sm211433666b.87.2026.12.17.14.37.28
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:37:29 -0800 (PST)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec72108a00so725387f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:37:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGUF/BaBOjY15K8yrnSrfmwSaasYAQc7UOCdg4NOpiULEkzk8mwnA+lZrmazgcQ0eGAVEmSqrGyCR/9v/AHgFy/@lists.infradead.org
X-Received: by 2002:a5d:5d85:0:b0:4e5:1d33:66b7 with SMTP id
 ffacd0b85a97d-4ec1d6a4e11mr5463947f8f.34.1797547047902; Thu, 17 Dec 2026
 14:37:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com> <20261216094143.440240-3-vamshigajjela@google.com>
In-Reply-To: <20261216094143.440240-3-vamshigajjela@google.com>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 14:37:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WkVrrvjX75=jTzdaJ97e1vWkUA4OGmvn9zqR+ta-wBoQ@mail.gmail.com>
X-Gm-Features: Aa3M54pwS210mVn7LuxwH9GpibhCGCosc_IatCT_rGHbDfjZjIDOY6ZnPR-6GMg
Message-ID: <CAD=FV=WkVrrvjX75=jTzdaJ97e1vWkUA4OGmvn9zqR+ta-wBoQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] spmi: Add SmartDV SPMI controller driver
To: Vamshi Gajjela <vamshigajjela@google.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143733_311673_E55F7246 
X-CRM114-Status: GOOD (  23.37  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, Dec 16, 2026 at 1:44=E2=80=AFAM Vamshi Gajjela <vamshigajjela@googl=
e.com> wrote:
>
> +static void smartdv_spmi_read_err_status_dump(struct smartdv_spmi *sdrv)
> +{
> +       dev_dbg(sdrv->dev, "No response frame & parity error: %#x\n",
> +               smartdv_spmi_readl(sdrv, REQ_RD_STATUS));
> +       dev_dbg(sdrv->dev, "Read data frame error: %#x\n",
> +               smartdv_spmi_readl(sdrv, RD_ERR_INDEX));

It feels weird that the above two calls are dev_dbg(). Presuambly this
can't be some expected/common error since the only time it's called is
right after you've already made a dev_err() call. Should you promote
those to dev_err() to match?


> +static void smartdv_spmi_read_req_data(struct smartdv_spmi *sdrv, u8 *bu=
f, size_t bc)
> +{
> +       u32 addr =3D REQ_DATA0;
> +       size_t len;
> +       u32 reg;
> +
> +       while (bc) {
> +               len =3D min(bc, sizeof(reg));
> +               reg =3D smartdv_spmi_readl(sdrv, addr);
> +               memcpy(buf, &reg, len);
> +               buf +=3D len;
> +               bc -=3D len;
> +               addr +=3D sizeof(reg);
> +       }
> +}

Officially, the above is broken on big-endian, even if it'll probably
won't ever run on big-endian. I think it's slightly better as:

    __le32 reg;

    len =3D min(bc, sizeof(reg));
    reg =3D cpu_to_le32(smartdv_spmi_readl(sdrv, addr));
    memcpy(buf, &reg, len);


> +static void smartdv_spmi_write_req_data(struct smartdv_spmi *sdrv, const=
 u8 *buf, size_t bc)
> +{
> +       u32 addr =3D REQ_DATA0;
> +       size_t len;
> +       u32 data;
> +
> +       while (bc) {
> +               data =3D 0;
> +               len =3D min(bc, sizeof(data));
> +               memcpy(&data, buf, len);
> +               smartdv_spmi_writel(sdrv, addr, data);
> +               buf +=3D len;
> +               bc -=3D len;
> +               addr +=3D sizeof(data);
> +       }
> +}

Similar to the read function, the above is slightly better as:

    __le32 data =3D 0;

    len =3D min(bc, sizeof(data));
    memcpy(&data, buf, len);
    smartdv_spmi_writel(sdrv, addr, le32_to_cpu(data));


> +static int smartdv_spmi_build_ctrl_reg(struct device *dev,
> +                                      const struct smartdv_spmi_config *=
cfg,
> +                                      unsigned long clk_freq, u32 *ctrl_=
reg)
> +{
> +       u32 max_scl =3D cfg->max_scl_freq ?: SMARTDV_SPMI_MAX_SCL_FREQ;
> +       u32 prescaler =3D 0;
> +
> +       if (max_scl < SMARTDV_SPMI_MIN_SCL_FREQ || max_scl > SMARTDV_SPMI=
_MAX_SCL_FREQ)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "max_scl_freq %u Hz out of range\n",=
 max_scl);
> +
> +       if (clk_freq < SMARTDV_SPMI_MIN_SCL_FREQ)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "i_clk rate %lu Hz below minimum SCL=
 %lu Hz\n",
> +                                    clk_freq, SMARTDV_SPMI_MIN_SCL_FREQ)=
;
> +
> +       if (clk_freq > max_scl) {
> +               u64 div =3D DIV_ROUND_UP_ULL(clk_freq, 2U * max_scl);
> +
> +               if (div > FIELD_MAX(SPMI_CONTROL_PRESCALER_MASK))
> +                       return dev_err_probe(dev, -EINVAL,
> +                                            "i_clk rate %lu Hz too high =
for max SCL %u Hz\n",
> +                                            clk_freq, max_scl);
> +               prescaler =3D div;
> +       }
> +
> +       *ctrl_reg =3D FIELD_PREP(SPMI_CONTROL_VERSION_MASK, cfg->spmi_ver=
sion) |
> +                   FIELD_PREP(SPMI_CONTROL_PRESCALER_MASK, prescaler);

FWIW, the fact that we're jamming a "spmi_version" into the hardware
based on a "compatible" string feels really odd to me.

I did a little bit of research here, and it sounds like:
* The controller actually supports talking in both "v1" and "v2" mode,
which is why we program this.
* Whether we're talking in v1 or v2 depends on what else is sitting on
the bus. This is more of a "board-level" decision. Thus, it doesn't
_truly_ fit something decided based on compatible.
* I guess you had a property for this in v1 but you were asked to remove it=
.

Realistically, nobody will ever use "v1" here. I would say it's
slightly better to simply hardcode the "v2" protocol here and take it
out of the "smartdv_spmi_config". If someone ever comes back and has a
reason to use the "v1" protocol, we can evaluate what to do then.


Probably nothing I've said warrants a v4 spin?

I am nowhere near an SPMI expert (this is the first SPMI driver I've
ever looked at) and I haven't manually compared the driver to the
downstream driver or datasheets. However, the driver looks clean and
well-written and I can't spot anything wrong with it. I've also run
this through some amount of AI review and it is similarly happy. I'm
happy enough with:

Reviewed-by: Douglas Anderson <dianders@chromium.org>

