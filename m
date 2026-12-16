Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B24F606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QeMnDOig;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Lgal7RbO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=; b=QeMnDOigHnnflc
	jSqgEyoZTFIQIDCmzhOx+ewezBhzGkbTNIGVu6YHrXBIwCV8EmpRfzSvVsTgzeFJM+Q+PyP90r92+
	gU1iJXCxA+g+xXzPU25wLhQ1oto6gecKEO0ti88RGMZkRzsnt95sRpe6HbFT/up9EHLEquTNVvafW
	3C0iGYZFgHNEemJ86mXsatjnrDyWdlh144wzfNqOyIajkIjY7yBR9iITImMeiyIrx3rNiI4C8p7fF
	JoxPFabZmVB9Ef96saIAvvt5fw4K0Q1OZ8lSS7jSkMZF73lF5lAmKfq8ymJC+NMMzbQt4bNFaT8Cc
	SXgWPjPu7xWFG2zP0FYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlyS-0000000DKKf-0FX5;
	Wed, 16 Dec 2026 10:11:04 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlyO-0000000DKJG-2hCp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:11:02 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c521de65d01so129018166b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415858; cv=none;
        d=google.com; s=arc-20260327;
        b=ZOnBxYSaQQGNqja0tMvOSSHv6jb4/UVXNusBSOsx81IpJqXDsKgqU0neTGMev/J03d
         LDs9IneXH57J66PsJ1tSFMlQvXYs0RZZCLMPvS4wePJSzkofjWV7AErJSVCbQYv8WORQ
         9lSAF/qCxSgT8GKqRg6oAjxOrRM0O7lG6aH5f769K11uS6PkNXveGJnW0ErV1dNL2qKW
         DtchgqQ1m2tse0v76jZBXoD2rVheipacMsr9bXAAb+Aga3lfAV7zO1px7gro3STmf4O7
         MA5bZtZ/PdoeMuRgSf5tGfgeLCIwfVzfOL4xSA2MiWWC7Zn2/UqhodBLgy2FI8H4HV1e
         h4Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
        fh=5/C3nqI8v18BvyCkmsKzzWUK5AL+yqDZWQnJLIx4Hic=;
        b=RON3IreTFzOf4fXHmMZS/6/DHCiDLkVkCAzc/LZqO80Vv0JbUOOGpXFgFV4qIJlF5E
         GcLPjxia/RgLOpwVMGi4aybtxZbunLEkbk+TsWWrbnmcjSN0yrghnQ3C3CmPxpa+43Ny
         /MmkaDU/T8EHLGcm2ZE3nIdX999vfuvRtqoKSeke7MRWUtoDdENBZysd2tDcCVvt4iOC
         qIfm1JRtikgTdQY1oqSUzbQoCwG4VahU26m1hT/Tra0pr3Hd8ZqdV7npo6bJMFBnTddz
         t3isKKE461/nbGhLeJXXYI+w5/h5BO7Hg1xQ/NCDvNxs82BmocYnzEgzgeldQexm2pEG
         iKQA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797415858; x=1798020658; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
        b=Lgal7RbOAVvurEzaggJX6mxUU6krSfaJgGLyofw+Puouq8jchnNpqzD4h6ln8JP7s0
         54EF+WpUeSOQk2BLJuxDjUhKBAH2sWbCpP4t1xIYky65AF5waeDigKi1eDavj/mSV9Px
         5VBMDLS185NjJViBg19SwyIdTrlJhaF4VpQUnOVzzUC2TQ8GUERIhzk76D5o6ZwXRd2l
         INGMnvX79K17dnMYlMsBlQtmHyelvF4oIAVDJ1kXrvabK8fLHowZj23PN3SoWq1LcTNA
         o9dS2BvkYeHPNp2Eu4FVLW7xZ3p1ytieeCAd0cpK/Z85p/JUtUb5X/OVYUIk1djqJBcP
         LPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415858; x=1798020658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
        b=s78HhsDJ6/rkLCRtWLQB5/wWIuMi+9P84jZd3/jiRXD3FUAt1K0LL3Ot2aAQnVXos8
         rE2cU4+OT5u6iqZL0le3Lz9LLNpbRdAviJyU8co8+5IMYofBlX+sYeo+aWclaYt9Yh4U
         tSYKwySLA3ZU4+Ny94Dbyp9qowN7A/4z7y8rD96sqNB6+asOM+f/F+7yiwufOFYyTgZv
         8yPI3pqY/rytoOAyLzVJv565FTH6fscRalduY3x16kmUFAhwX9NjDs6ZjbmzWocgtquq
         aNO7J8UUlknRJaVguzIYxokx6DzD/3+cqZw50aEsEi9TkbjwBvs8uzjX5afi8Kc3j7qB
         DMOA==
X-Forwarded-Encrypted: i=1; AL+hErGJwzw0Hq9VWXH5uGGksiapBhkYRwYLol4CTbIgbhPrBdNHJHp//xDjZGDc0L3zxFsgkUou8ot+xG4grBoKEU2k@lists.infradead.org
X-Gm-Message-State: AB4q+uH4n0leHOCpqyUHGgZ+zqagjTRTvTku4w60ybihSGwNudw/3rAq
	e2s5wcH/grZMHU7DeCbIiLzWX5QDItxXhjg+GPgA1Yld3Ats5DQykeTiQoIMLcxCHiXsQEzlvo4
	YVqoE3WexcN6+2XDCnul6MJEnozrVDQ5nHKxtxnypVw==
X-Gm-Gg: AZFdTZfZEf7xldrgRpKeEY5tzHgmq+XViE5uhPU6UbQ1ClvT5SolpTn+YrReXO/0Fqh
	EqZRZ3D7Lj5QZD3sq6S1E6pyZ3JhP6JK3bojymyuyhwxiRmES2mJdoeqAHFKlOJt47x/VfndGUh
	vq3EPc4v8p/HNmOWG6mdFoaEFqa3JBNg3twjunFLRumdpyl7+etJhQNWUnsl8Hgkc+R+QuO3oM8
	blVtwq85dQQt7YBIsjytQZ+dLm9qg3hk1HePqoq3HOgedv02oaIOMDM6hb73Aa3ViliXdumFs70
	Twf5sldhmnx45LDOpGr3jK917SyV26I+Jj+7UefVXDF/xFnSdyjw7qLLkFyhS9GwZ9EkBEP8Wg6
	p0vV3v8yuPZDc0EM6itti3Xkd0XnJSmgn39MoDcQrjLcoRCm3ioxxk7zBfnTuMp7/uBJHzxa7jd
	fzl7Vhx4XHvD1uQw==
X-Received: by 2002:a17:906:b356:b0:c55:8953:a755 with SMTP id
 a640c23a62f3a-c566e6080a0mr148309266b.44.1797415857973; Wed, 16 Dec 2026
 02:10:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
 <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com> <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
 <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com> <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
In-Reply-To: <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 14:10:50 +0400
X-Gm-Features: Aa3M54qclheJgG9-Dt0P2ba8sukzopI1T1zaAk5cg5dlAI551v4EgmkAZ-PWf0M
Message-ID: <CAKTNdwGOCTWej3BOZ_Qgi+L3xWwdfRaY5QmxcfZm2NX0nN0tAA@mail.gmail.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_021100_713417_DF1A6ED9 
X-CRM114-Status: GOOD (  32.85  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 1:18=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chips=
.com> wrote:
>
> On 12/16/2026 4:55 PM, Chaoyi Chen wrote:
> > On 12/16/2026 4:41 PM, Alexey Charkov wrote:
> >> On Wed, Dec 16, 2026 at 12:32=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock=
-chips.com> wrote:
> >>>
> >>> Hi Alexey,
> >>>
> >>> On 12/16/2026 4:24 PM, Alexey Charkov wrote:
> >>>> Hi Chaoyi,
> >>>>
> >>>> On Tue, Dec 15, 2026 at 3:44=E2=80=AFPM Chaoyi Chen <kernel@airkyi.c=
om> wrote:
> >>>>>
> >>>>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>>>>
> >>>>> HDMI and DP generally require an accurate pixel clock, otherwise it
> >>>>> may cause display glitches.
> >>>>>
> >>>>> Let's check it in vop2_crtc_atomic_check().
> >>>>>
> >>>>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>>>> ---
> >>>>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++=
++++++++++++
> >>>>>  1 file changed, 29 insertions(+)
> >>>>>
> >>>>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers=
/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> index 76d151b8bc52..16c0e4ae24d1 100644
> >>>>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(stru=
ct vop2_video_port *vp,
> >>>>>         return 0;
> >>>>>  }
> >>>>>
> >>>>> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> >>>>> +                                       struct drm_crtc *crtc,
> >>>>> +                                       struct drm_atomic_commit *s=
tate,
> >>>>> +                                       struct drm_crtc_state *crtc=
_state)
> >>>>> +{
> >>>>> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_st=
ate(crtc_state);
> >>>>> +       unsigned long request_rate, round_rate;
> >>>>> +
> >>>>> +       if (crtc_state->active &&
> >>>>> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
> >>>>> +           (vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_HDMIA |=
|
> >>>>> +            vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_Display=
Port)) {
> >>>>> +               request_rate =3D crtc_state->mode.clock;
> >>>>> +               round_rate =3D clk_round_rate(vp->dclk, request_rat=
e * 1000) / 1000;
> >>>>> +               if (round_rate !=3D request_rate) {
> >>>>
> >>>> This looks overly strict. I'm pretty sure the VESA spec allows for a
> >>>> ~0.5% tolerance around the requested rate, so this check will fail o=
n
> >>>> perfectly workable pixel clocks for weird display modes (i.e. not 59=
4,
> >>>> not 1188 but some obscure non-round rate - I've run into a lot of
> >>>> those when sampling a dozen of different monitors my colleagues had
> >>>> access to).
> >>>>
> >>>> Should the check be on a range around the requested rate instead? In
> >>>> my testing, up to ~0.2% deviation worked fine, but not necessarily
> >>>> 0.5%. This is important because we only use a table lookup for PLL
> >>>> rates in Linux, lacking the automatic parameter calculation that the
> >>>> vendor kernel and U-Boot use. We cannot realistically anticipate the
> >>>> parameters for every single obscure dclk rate that every display
> >>>> vendor decided to include in their EDID.
> >>>>
> >>>
> >>> Yes, the current implementation is still quite rough. The main reason
> >>> I did this is that the HDMI PLL can basically generate any frequencie=
s
> >>> we want . I will relax the requirements in the next version.
> >>
> >> HDMI yes, but DP less so, as it relies on a system PLL for its dclk
> >> sourcing. Furthermore, our current defaults leave the dclk parents at
> >> a shared system PLL rather than a dedicated fractional PLL, which
> >> further complicates things for DP. In my local Flipper tree I'm
> >> reparenting RK3576 VP0/VP1 dclks onto VPLL. This has been working fine
> >> for some months in our testing, so I'll probably send patches for that
> >> after the merge window (though I can't vouch for other SoCs).
> >>
> >
> > What patch are you referring to? Do you mean adding some special
> > frequency points to the PLL table?

Reparenting dclk onto VPLL, allowing dclk to set parent rate, and
adding extra PLL table entries for the display modes I ran into which
were not handled by the existing table.

> >> For HDMI I would expect that this check always passes anyway - doesn't=
 it?
> >>
> >
> > Basically yes. More generally, it depends on whether the parent clock c=
an be
> > assigned to the HDMI PLL.
> >
>
> And no.. If pixel clock > 600MHz=EF=BC=8Cthe HDMI PLL will be used by FRL=
,
> so in that case we have to use the CRU like VPLL.

Right, I almost forgot. Although in my experience FRL has been very
forgiving of display clocks: for a while my monitor was running at
"160Hz" over HDMI from RK3576, while in fact the pixel clock provided
only 129Hz. Same monitor over DP refused to display anything back
then.

Best regards,
Alexey

