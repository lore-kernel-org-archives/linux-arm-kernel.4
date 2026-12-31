Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3475606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OrPwmPiF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmCca2m3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CubyyJbfRewuND8Qh/UdIbWeFsR9fKjBfJTKJOGQV4M=; b=OrPwmPiFDGXNGg
	Y7HejfAajJcvNFsooWm0DCkpXygBBh//Cj0r7mMZV+q77KDCUc/qJIogqP3gIQ8UWxAy45F9JncD2
	b/sOt1xDpvYiHrwqbCc/YwucTY58wotLfE0SCc05qZkhFyjCZUw+LEXrr8qHnFrPUbI5EDKsCwR9w
	o6CXH/vJVLPtcQ3NJfwR3W599Zk0xDxEl8uLSkvrx3c24x1htZBfaTxEahAHdDSYmdY5LaknKHc4W
	rl+BDn3jou9NMvCIMlB92Hg7HFZ3yLeqqFK1DQxVUyeGUGfKVCX8kyCKH8SWTk0XX02m9PCBi6D1r
	YShIx+/y7fyFn2FWCwDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJy9-00000000LqI-3RDn;
	Thu, 31 Dec 2026 17:29:41 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJy6-00000000Lp6-3gcN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:29:40 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso30024005e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738177; x=1799342977; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CubyyJbfRewuND8Qh/UdIbWeFsR9fKjBfJTKJOGQV4M=;
        b=lmCca2m3RrFsJIF/mDiwgc/IZTPixZ2axjamwtdd6GK1cIi6RzWBtli4F4OJR0YhSY
         dPQq8fIJ76PBoJdjlbUFyBx7YD0nRGaZs/vVmQhOFXkxt/643dmB28ZU6RYwe86fOoPu
         CUtDpzZjuFelOpPrGwQuwLWd8LfTCUfhnVcXtGQ5EOIdQ+o/H6vgPNFfPEZ9V22tbwMI
         uK+SUkajY5LZg6wM9iBAoKb2BwJ319t1h7QeltWKE0ClyEvEt9WGB+jBek6RZj3KhV6I
         X7HhVE2ur+MZMHiG69WsuyMyvBVOO+m2ug7MXtrCNrN3hLOpywFuvI2zIRPFIetdkISM
         ofpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738177; x=1799342977;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CubyyJbfRewuND8Qh/UdIbWeFsR9fKjBfJTKJOGQV4M=;
        b=YopC8dg3nh55bw1SFaGH4JJwAUVDTGACweQDBeGSB9fqS5j2fgqabC6GNifgUUikRL
         nq0T680eVrG7fPq1tFX9QaL4vX1/yx/wit8J/bEVheAeXSD9NgopXUVLfXzWP3R4ssyK
         dmClAEwaWDnru2GQfBZphjKP13KsyRW/4QlZL4Lq42nYKYXURyStmQUiEP93NKJZMuEI
         ghGskNiqWolbMOsCUmd/6o8mOe6QR/sK1hwGNp32w6MM8OimKijlVsb2FrKQPLbE7mXP
         lCShtJI3CzoCfeQWALzCX0ke+vo5VJo4hHs0exwY7ft7q+eFi7ePqv/SjuhluTlokQg9
         8Uag==
X-Forwarded-Encrypted: i=1; AL+hErEGzrM1IlEdMDmwKzkTMWqh3KWmhCHFMyt98tqEkH2QyTOXSWH1soD5MGYxnFKmJ+kujKS+cTPsvvGu+XwCB1G2@lists.infradead.org
X-Gm-Message-State: AB4q+uFdg3a9NMZz+bZNXhg5CuMI/WvsfqQDyOyPyi2HsV6ZgcCFsKb3
	3S2OAe5Auxcyc9jP+eSTMBZqTSQUgsMc6OhXnDaN9A86W6HCiQXRKjzRAcxelsI=
X-Gm-Gg: AZFdTZeyEHji9sxgvsolMPqT0LIZW6rQ3ObrlUZd380iy/HvR1qnZp4Qph81mdDNYcM
	E7auVEkrF/s6Z4s4NcinFuadNm0VyiIP8b4+Pj0ctWkSqrvJQO5Px8S7D+uymSW5KC4pdjQsjHb
	3q70FhM4Coo2+gPlPiqV24A/6A6nsayG8TpjokSSv9uaIBPJK5dxXKmGdBXPOJlrMFDM9cGeH6U
	ak6r7Ksd4/j32Knrj57COcBs4XUdVdYYCVPyrHIRwktqN8wzHJo3lQIamLe0SGLohkTohg0/FCE
	WyyeJUf1xFhNiMxwqYF5z/vujxomgwWhSHAbLLQgdiLtR/XQfjX+AljLVvc0mGB/OPv0M1TDdrj
	WHeVGeACQHPXT8C3TvAICC8lsEHLSAurOQoK1bORKWSbjJOUvyF89nPHYLkFKx1fJZcF11zOAWx
	LqTVnQ8iwLsBbraoz9mEIaMTUgIqkHaWUu3QNJnSjZ8y6UU0phmGPIASLrdY05C9kbFV9gHQ8qm
	xP03dofB7eEwBaeEL7o3ZwsWSO3P39pQRJ767Fy/owm3aHAHF0y1SXJ3afyKZmjW+8uvxoiyU3y
	HS1TawP2rj9jIo5xTsOMtytz8ajgo/BimNubEAIXFL2/9DpAgbTIwGnWtsl9hk75tyAyMWQfYkj
	LiLEX7HYI97PYFGPeloSuqJE5O8QrC0wEUZpSdYTpzGs0QDughfs6
X-Received: by 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdcf8bd5f0mr492345205e9.7.1798738176890;
        Thu, 31 Dec 2026 09:29:36 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm60620856f8f.33.2026.12.31.09.29.34
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:29:36 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1
 FRL mode validation
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
Date: Thu, 31 Dec 2026 18:29:24 +0100
Cc: Helge Deller <deller@gmx.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>,
 kernel@collabora.com,
 linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <286C38F7-281F-4A74-99E5-ADC93542B73C@gmail.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
 <20261226080445.59967-1-pavone.lawyer@gmail.com>
 <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_092938_942523_F570E263 
X-CRM114-Status: GOOD (  22.71  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

You're right, I missed that path. If the committed state has scrambling =
or FRL, the reconnect already does the modeset, so my hunk isn't needed =
for the case I described.
The only gap I still see is a mode that runs on TMDS at 340 MHz or less, =
without scrambling. drm_connector_hdmi_sync_scdc() returns early there. =
If the new sink supports FRL and its max TMDS clock is below that rate, =
the next commit with the same mode switches the config to FRL without a =
modeset. This is again from reading the code, and I don't know of a =
display like that, so it probably belongs with your theoretical cases.
I can test the next version on my ROCK 5B+ with an LG C1.

Happy new year!

Sav

> Il giorno 31 dic 2026, alle ore 17:50, Cristian Ciocaltea =
<cristian.ciocaltea@collabora.com> ha scritto:
>=20
> Hi Francesco,
>=20
> On 12/26/26 10:04 AM, Francesco Saverio Pavone wrote:
>> Hi Cristian,
>>=20
>> On 2026-12-23, Cristian Ciocaltea wrote:
>>> + return hdmi_frl_config_from_bandwidth(frl_gbps,
>>> +       &conn_state->hdmi.frl_rate_per_lane,
>>> +       &conn_state->hdmi.frl_lanes);
>>=20
>> These two can change while the mode, the bpc and the format stay the
>> same, for example when a new EDID moves a mode from TMDS to FRL.
>> drm_atomic_helper_connector_hdmi_check() doesn't compare them, so =
there
>> is no modeset and the link keeps its old setup. sashiko reported this =
as
>> well [1][2].
>>=20
>> I carry this on top of your branch. Feel free to fold it in:
>>=20
>> @@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector =
*connector,
>> if (old_conn_state->hdmi.broadcast_rgb !=3D =
new_conn_state->hdmi.broadcast_rgb ||
>>     old_conn_state->hdmi.output_bpc !=3D =
new_conn_state->hdmi.output_bpc ||
>> -     old_conn_state->hdmi.output_format !=3D =
new_conn_state->hdmi.output_format) {
>> +     old_conn_state->hdmi.output_format !=3D =
new_conn_state->hdmi.output_format ||
>> +     old_conn_state->hdmi.frl_rate_per_lane !=3D =
new_conn_state->hdmi.frl_rate_per_lane ||
>> +     old_conn_state->hdmi.frl_lanes !=3D =
new_conn_state->hdmi.frl_lanes) {
>>=20
>> This comes from reading the code. I run with the change, but I =
haven't
>> tested that EDID switch by itself.
>=20
> The FRL config in the connector state is only the initial target for =
link
> training, while the trained rate is tracked separately.  A sink swap =
resets its
> SCDC FRL_Rate/Scrambling_Enable, which drm_connector_hdmi_sync_scdc() =
detects on
> reconnect and forces a full modeset via =
drm_atomic_helper_reset_crtc(),
> recomputing the FRL config from the new EDID. =20
>=20
> Hence, the scenario above should already be covered for any mode that =
requires
> scrambling or FRL.  However, there are additional (mostly theoretical) =
use cases
> which are not properly handled.  I've yet to dig into all the Sashiko =
findings,
> so we might eventually need to extend the atomic check, among other =
things.
>=20
> Cristian



