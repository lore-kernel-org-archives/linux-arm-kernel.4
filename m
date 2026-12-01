Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946BC606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pIbxL0v7;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Rp1ZCoqv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pxjLMneI0QLqK02QIDjpnS5cTg5esALtMnf+VFr1RRI=; b=pIbxL0v7DPBU5hyJDqnQd8pkbj
	cbHZFo/6K04EsrsNlVE8NjeFeOOmhR+lpwnRab0Zgpd9yA+s91m/D8S/Gply3UdcOdhgxigkelpOT
	OHfUwQfXLUSHEFfSpntV299Qiy/RIttCv6TGnjhlZVjnhTx+E/BmpUr8Kt67Gj1gRpZlhqwfJ1b1h
	HMsbFXoaarKvv/cjyP2zVGo0ZWzDCk8RJ/AqFWfnF3+LP1Lb7KeOt6DSStTGE7vLxC9Orj9zpP+or
	TNympqtxVhiokAY189f/tCbmtNUaKSEJi8Udcp9alqb2HNtuo0XjLVph9jCqGBimU8UyD9tNm2Pjs
	+GzbvExw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK0I-00000007Ai6-2u6M;
	Tue, 01 Dec 2026 09:18:26 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK0G-00000007AhE-1Blo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:18:25 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A79F6201E6E;
	Tue, 01 Dec 2026 10:18:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796116701;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pxjLMneI0QLqK02QIDjpnS5cTg5esALtMnf+VFr1RRI=;
	b=Rp1ZCoqvmYCN6JbFvd98KUHxq/YFC3hhadbkqkbNQQXydL92CrR4Pr3g0iNumFA5qsNKGy
	WtZcCYqEZWgQtePoBaVLZML6gSvlKwUK4W0hNt2eo9IPbJRyKHjSPOtBCV7TQ07sCqwl+I
	e/Sl+DzqH3aLiae041RAS5WAiT0tOsx09TL61QwUTnkAzhZSQFKNyzjDP+cU8MVQkI2AvG
	+FsEIjorDWiKmrPjqxYHPvc8UhWPGuK3f21JOstk4B92/aV7mXaX12u+GVfb1GRbnE9pMX
	txlfNxE4sWTyjj679YfzFD0l7xQbz+mZdm9zKLfbePeyLixLTkfnz9e5OUOBww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796116701;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pxjLMneI0QLqK02QIDjpnS5cTg5esALtMnf+VFr1RRI=;
	b=cO3CTU+Cxohb8INfc1jC7maSQ1NwKbr3yj8TQlAAc/Le9eil1SKW0HTKct30/lbqNY2u64
	kej2411/DVHHt7/gCX5TB212gg1RmSuST2xBN7M9OYgSoQ91w1l8XY8976GgkHg6+f7cfr
	/YYaVHPWJy2jXOrMQuEPxpmvgowiV5XBZq6XZ+uLZhn0xlzsnNy83qz21Or/LE4WcO/9l+
	BBHCDrOO0HJcGNolnmrxsqOffnDSX5WwElmnUkRxkOidASFjw/CTCoYDo9jVKHtUEDU32l
	o76AcQ+5NlTSiDribSX3pMHDZ5LfHmBF51172T/8I4PUODIjtoZgcv3z6S5Etw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796116701; a=rsa-sha256;
	cv=none;
	b=c/pEETG0OhLRoIwCGUkDeCo2u0zcB5JgM5xRUMYdiRkqtyrNAbO5IO+eJl1h21/Jwe5AuP
	WREc/4R2o5Zx1yxIjKLqhzxaJndd9CIxTD8o4z7IqB3VXuKSUZOvt2Bizmw2Rdp8mpciib
	7oToi78eg8WABhmqGycloA5j9OrkTGOpCrn+GUqs1NQAvhcyCPXaCsn95uCTn9DMzUNaIi
	4TID+Mad4uY1ldfzan9CYhXA/6GzLoowLa0FOE5It8LA5UbTUv+MsNc+cCvv69y7npbMWW
	ZIp3WK+K704XoYbPMFMZ3FIzT+/c2xZYG/mwDiK3/NNNj0gXYmqgDQ1NQNGiSQ==
Message-ID: <e85aa6b4bab3e5cbea556b8474d94c5d797db44a.camel@pengutronix.de>
Subject: Re: [PATCH 04/11] drm/sun4i: tcon: Request LVDS reset as shared
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Jernej Skrabec <jernej.skrabec@gmail.com>, Chen-Yu Tsai
 <wens@kernel.org>,  Samuel Holland <samuel@sholland.org>
Cc: mripard@kernel.org, maarten.lankhorst@linux.intel.com,
 tzimmermann@suse.de, 	airlied@gmail.com, simona@ffwll.ch, robh@kernel.org,
 krzk+dt@kernel.org, 	conor+dt@kernel.org, Andre Przywara
 <andre.przywara@arm.com>, 	dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, 	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 10:18:21 +0100
In-Reply-To: <20261126214433.3562326-5-jernej.skrabec@gmail.com>
References: <20261126214433.3562326-1-jernej.skrabec@gmail.com>
	 <20261126214433.3562326-5-jernej.skrabec@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_011824_531230_D9C2E3B5 
X-CRM114-Status: GOOD (  18.52  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Do, 2026-11-26 at 22:44 +0100, Jernej Skrabec wrote:
> H616, and other SoCs with the same die like T507, have one LVDS reset
> line for both TCON LCDs. The TCON driver requests it exclusively, so the
> second TCON LCD fails to get it with -EBUSY and the display pipeline
> doesn't come up when both TCON LCDs are enabled.
>=20
> Request the LVDS reset as shared. The driver only pulses it once in bind
> with reset_control_reset(), which is fine for shared resets, since the
> reset core triggers it only once.

Is there no ordering dependency, e.g. between TCON and LVDS resets, or
between LVDS reset and enabling clocks?

> Signed-off-by: Jernej Skrabec <jernej.skrabec@gmail.com>
> ---
>  drivers/gpu/drm/sun4i/sun4i_tcon.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_tcon.c b/drivers/gpu/drm/sun4i/s=
un4i_tcon.c
> index 20740fa10ce8..77b6026bc895 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_tcon.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_tcon.c
> @@ -1170,8 +1170,11 @@ static int sun4i_tcon_bind(struct device *dev, str=
uct device *master,
>  		 *
>  		 * If the property is missing, just disable LVDS, and
>  		 * print a warning.
> +		 *
> +		 * The reset is shared, since some SoCs have one LVDS reset
> +		 * line for multiple TCONs.
>  		 */
> -		tcon->lvds_rst =3D devm_reset_control_get_optional(dev, "lvds");
> +		tcon->lvds_rst =3D devm_reset_control_get_optional_shared(dev, "lvds")=
;

It looks like lvds_rst could be a local variable.

regards
Philipp

