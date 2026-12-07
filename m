Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44339606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ACMK/HA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQC85YIV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=; b=1ACMK/HAWjunY8
	THHxDqPzsVSbl7PfMb2AzA6nINWRC9X5t0RYpmHWi3x7ob2//T0ItHOE1e2HJceDhMeS2lu77UhY6
	rt6ZFm1ERRuH9Sq7s0ohMwVK0rMTsR/FnIwiGsf/3IemKK8twPuqgEWCmSNmbPZKAoSMHMzFA/5Si
	2PUlHpVp7/bmpgatvatKjH3HOuVj7o6VmAR66zhcbQ1NertvRE0WjNLGo5m0xIu2lDV+uOIKfEAMI
	g7/WG2RrgS206xN94s24s7jLUDC41vEwge/KwXKtbRMdoE5XoKHObvt0D6Oer//2ugL8MRUOhuf6b
	g63m3fLkU0vYPaEtEBtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafR1-00000007FLg-01RQ;
	Mon, 07 Dec 2026 20:35:43 +0000
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQy-00000007FK8-3BS8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:35:42 +0000
Received: by mail-lf1-x130.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso4060787e87.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:35:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675739; cv=none;
        d=google.com; s=arc-20260327;
        b=TxZiqR9TbZ/YfVjYr8wl8uZk7dU5zQaa80buH16TDbpZ8J3mX/PP9bUfaSpQmAnm+t
         ETBjZNAnOfIcNeKJq2Wliu70zF2LXwXoPAzj0H0m3qg1fc1IV/He4QnBK0G7ayOhXYMQ
         SEHLW9h0pQflgCI3L1Bv5+BkMhhhbjF3In6CcIgu/TTigQwOcTDl+WSSWTGpYV3scESC
         seAaCJ7QxGZ8H9lK9gqXhEPFM5icjlIOrHcX0QxOJpnv27RF/TeyA/i383ygPRQ03FEs
         G/WssvAMjuGoH+tVKuz4VzTkgm6adrkrENbtUpbaSUfnUw0QeJRMpnhl/rApvl41Lfwv
         Yoog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
        fh=wBI1REZB3uyUGxp+Ti1k98V8nKxhoM1gS3b9gvANmy4=;
        b=SKxPolT89cWRzIRAUjpph13MrL3W8/rb+6xE0Q3clKgXtDOS3SScuWCKKGykoPtIwS
         KFhrJC/wxoU3tolZylwhie7poOW45ZTOLTACGW37yAMatrkFeZ5QZlBTm24S6lujEfLK
         OyIdSHTB/c8XAhdso+f2IqbEFsKq3mibzGeK0+Oyhyo92tMEMi5R+gCO0EtTeo8Sp5I6
         dPbKH5RNnJZBgokyxTUmnCZN5wE9W+tTlr96U9P6P+5yl1OFo8bh9YdwSTV7vis22Nhn
         eJOpPt0TknF0bNoLoasQNifOqgxKAbI1RVWzTTSNIVtnP361mkTZpeg9WkgB9lBX2taK
         XXPQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675739; x=1797280539; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
        b=yQC85YIVL/OjLULnwx+geyvq/Z7Jth6bNBZmz/AmEIwA8D4IAhr69F+DHrNvDQET35
         qGjzVCULljC9u2SnvqPJEmWp/WpArOE5ZJsqqhe5iZg4jxHeP1WhqyAVjn+s7SC6P6ST
         rijmzCi4AvkaK2K1l9BosKTos4dxNt7NCDniuKZ67vJoMlGZ7omYy91AA6SUXdm3cOn6
         ILBuzONqRZLZNrHNOezBq6ou0sYSodgB4xNGqnylfIKbbr71o75DechzE5yFsa+B6kZ7
         Cr6vXMr2wifwK9EdXXnOH3L29jvt3ggf6ANZNDOYBEousDI632eawnZ84r2/hRFbX163
         4pVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675739; x=1797280539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
        b=pcp3wE5qcGrJSpLvyN/Qf/YMS2v5j21RmIcaOo0JRoEmvhtFERw/b76JUc3jjs2BrV
         Z3E2e47HPw5Sr+wGXHG4E+MDouGNCgRPcE/uW6AtIRPScLcUVpHfht0lPNzzMrsvDqTz
         USyMQCMgCsLUB89BSnMg2Iy/kQPndUGKZhbT8GD0/MKfJR+wGflGTMRBmwwdVSTsUFBb
         X06A33XqotVwITML3HJdZQCjItHW/kBOwFZBmxc4vrpH70m5BXpDQ8+UXsuYZNVNjXRx
         mMrNY5XljICb1BPw2xR2sYShha+j8xnm4SQVZKQBwS3uEUodPxWeQKMN1Hqr7iFGTvCo
         L4sA==
X-Forwarded-Encrypted: i=1; AL+hErGEx8sHOK+/ZIWlNfSBxTv1rXnI6XzmidQoBOp6vMnheaDYsteqhnJIpayq5zdy4JhbI5Qw4v02ZWYbkNI1vAfe@lists.infradead.org
X-Gm-Message-State: AB4q+uFi0HcyaucrcHF1tr2R5Y8EebdllMQ2OTpuElYYy3ELT2hB3sGS
	gB7IylNXWOBP1B81AcV5mgyS16MkUnbO55/5EKl00gKCc9vh2OVyJ3erWPzvGOcA35iMNL1jlQf
	c/6CMjbWorXGHpnmggieMulWSfAF57t4=
X-Gm-Gg: AZFdTZdafgJ7MwM5ENXlFHXDolvA3HJBzLK7SyoVrgFvUpf7MJLRWbn5I5xpSIf+N10
	4eXkz8rrDZpkPyZYwbH+NF0IrCAe8m81m5X8mdBTpF2nhdjqTvjv1JIz3pvG/Ege8Id3K9FcqpA
	ZK0+I9AqHAmCQyR7roKzQspQ1hv4O8ci6NiKu+hx1lezXTXLB4oZzndBYpIKtWEZe1+qBiXaCng
	ukCcciTSWPBGXhur5ssM9xMkBQpsFMqWXtQk8+sGeRSCV5DZXlO/jys7uGAzXFg3JRxx36RRUBL
	7hFkiEb8KPeP4NnKAxcSHzWWRQZ969GI7EXm20nlhDY+taiU2WZckmZ006oMwhe5M7fWQxO0SS5
	TXaSEXVXkB8P3hTNIthNiEvxkH1U0Tsh6ZlXUfsiBDK1VcABVYxh+4vTVJn9c67me8/NuRaeIXl
	yWtwcpKMCou6vCVSJxRyzEE4pl6A==
X-Received: by 2002:a05:6512:252a:b0:5c3:5fb0:8519 with SMTP id
 2adb3069b0e04-5c386165aaamr2805039e87.27.1796675738535; Mon, 07 Dec 2026
 12:35:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207193010.158276-1-festevam@gmail.com> <axcRKv8CICV28Zgz@SMW015318>
In-Reply-To: <axcRKv8CICV28Zgz@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 17:35:26 -0300
X-Gm-Features: Aa3M54qaX5DUB7f-CnCB6-YFXLAY0X3jbp-e1t71tIgOdEtcc-u8MkvSBbXfOaY
Message-ID: <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
To: Frank Li <Frank.li@oss.nxp.com>, Gary Bisson <bisson.gary@gmail.com>, 
	Eric Nelson <eric@nelint.com>
Cc: Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_123540_986048_5E816489 
X-CRM114-Status: GOOD (  20.64  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On Mon, Dec 7, 2026 at 5:04=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:
>
> On Mon, Dec 07, 2026 at 04:30:10PM -0300, Fabio Estevam wrote:
> > The 'gp-gpios' property is not document in ovti,ov5642.yaml.
> >
> > Remove it to avoid the following dt-schema warning:
> >
> > 'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'
> >
> > Signed-off-by: Fabio Estevam <festevam@gmail.com>
> > ---
> >  arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
> >  1 file changed, 1 deletion(-)
> >
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/ar=
m/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > index 308db8af7371..a94428e3c25f 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > @@ -366,7 +366,6 @@ ov5642: camera@42 {
> >               reg =3D <0x42>;
> >               reset-gpios =3D <&gpio1 8 GPIO_ACTIVE_LOW>;
> >               powerdown-gpios =3D <&gpio1 6 GPIO_ACTIVE_HIGH>;
> > -             gp-gpios =3D <&gpio1 16 GPIO_ACTIVE_HIGH>;
>
> Actaully, I want to remove it long time ago. But I am not sure that
> gpio1 16 control what. GPIO1_16 connect to PIN33 of J5. But I have not
> found camera module's schemetic.
>
> according to datasheet of ov5642
>
> F9 GPIO0 I/O GPIO port 0 / AFC port 0
> F10 GPIO1 I/O GPIO port 1 / AFC port 1
>
> Most likely connect to F9.
>
> So I think it'd better fix binding to allow control F9/F10, even through
> driver have not used yet.

I'm adding Eric and Gary in case they could help clarify how GPIO1_16
is connected to the OV5642.

