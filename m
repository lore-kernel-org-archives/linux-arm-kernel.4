Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5D6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X66BznUm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xYQS0d9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SWrVUln98ZaOyD0kstEHORLMppFmCRkIatlQw+d345Q=; b=X66BznUmiAfI4O
	NwM6tyq6Eji/ET2IVCKyDY17JAzN81tgJQjaCfwI6H2+xoNBIK4VrXbKXPq1pZQOgEgc8lgdR8ZDh
	tj/qn8gvAGsh+vHNZrf+T74NtCrqhyFGGVa5LAw+AeVvREVC5eBJ20zKrY8tniVxg5Ja3LTb0ltne
	xxx1Nb4URpVmuu7BVTZB9XjM3BGTXjTK4dwbvTxUcwX4Ud1qgmqgn7YbmzJ+1Riz3qcoyWtLwaGb4
	0IeWUJJ3XCdh/OYA7A18KCo2IpFETmbVlFeD+/ocpnpYqlrpXsCGtVtXDJxtQpt1kapm53mgTKjyR
	W5WHs0YGQLqzek1hqOgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY998-00000005u3E-2XXO;
	Mon, 30 Nov 2026 21:42:50 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY994-00000005u2o-3a67
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:42:48 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso13430085a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:42:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796074964; cv=none;
        d=google.com; s=arc-20260327;
        b=OdrKHt0+o6r6kS8m2hkr/KM9WzPAzRgCsso4Dc7Usoq4NlY99iCsxVsLtLqIAmlJq7
         1lrmjMD+l+4IftkIymaiffqVVPG+hD1hBh6PZBy48dcA1POO1HiU14M2reNuu7oTjNmn
         4gb0qQ3P1UTmOO99SpPdIHXAd6yMnLG9V/YACEtXdzSt2KXnUDODLNTDR2HRRMJsIcta
         DNcpKJZ1vKCSHKZN8uSHOJMI92i648jPGck8EWckqQqRIYjCeQpdsdgL2SL+77UyOnNb
         XPvqGD0A02u0MwW/Wrw+LT0Ub9sswktXx0m0a1tM9KOn2Zr63sl4InpYkRt/XKrcp+wI
         GVBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SWrVUln98ZaOyD0kstEHORLMppFmCRkIatlQw+d345Q=;
        fh=0TzRPaV9ZU4WaulpFzn0YckpvC6q7bRO7vGZvAMKJfE=;
        b=RwLHuFYyIPEt7VkoBVQtAQfu+5dTfs5+Ltk+EFA/uqk8kppMuU0w8zXGe3726PrzCE
         QH+0Ya8ALBZlh5jD/pGaFTBnjxfJouYac0B1fbUejTlPsYSXSvAnHRJ/7t4bycHqTFhn
         tvkj9el4gM6L1cjLuTtzqby7JFuGbsEetGwhoPPjy4UU4tL4SR1gC4RIu58vKShqD3dM
         88Y6Wxkidf2AO1CQVYHqLGkLlhrRLv0pZC1KtsDJLWIiiqj5gyQNYc83NrFQQRCT5pfd
         BHZeP+h0AZeyzAKaEqW7Gy7DIMtHbSzQuuDD5uUGQ0pNgwd7g6HpG2ynqyb5/9du5KIn
         T2fg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796074964; x=1796679764; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SWrVUln98ZaOyD0kstEHORLMppFmCRkIatlQw+d345Q=;
        b=0xYQS0d9flhyaSq79aWY4s/77bQHhNppyEcX6vGQS1KokRXuj94SXcNoryx9gtQx7p
         iC7D6eMKTxA6TOlDuU/bWxMIsyFWZYRextmFden/QI6rHmYprF27vhhJKzBYN94y/qtt
         JMvmC7XNC5Iyl2OH9h+b3yuawEal1gc8iuRFQi04+vWtXafEq4+xNtelfnKnDzYnf1Py
         5Ziafbzmrlxn2qYq9uVoWQGBHeMV3Jv02x1862tzIME13KmgRzDuoiTdQJMB12CrgsTU
         ziO1ZSwrDUTgoBWQQZMUr7hK72RknZKocJo8amelyqXaMT1hKGSRUPHwVazba/LKdWoX
         9iFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074964; x=1796679764;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SWrVUln98ZaOyD0kstEHORLMppFmCRkIatlQw+d345Q=;
        b=kJIK9fkhPkWkFydBdTifpH1aFcmMFjtHHFMdG/LkRJghbTAErFgZvxCRsuad6g3uPd
         LKPQ+ZN47OzK1rMOcJHMXGWIx3Lj4qocCtfeOeMGl/+u6rE3yV7Y5jvUOhxBvl5ikZ2y
         n3LYnvdwl+jiyJ1shmDA1kNA9RrDCETaLPOfnb1alDOr6P8XbUooRwNxY8AlhhSnmQeu
         3GeWsC4XuheHspd6vQZ6fTFZorXFeMDFVc+MiAPJqfOKnK6xkQQlPCMiFdq+wORbwOVp
         rmt/zu6lv2xkjAhQ6b2YmgjKzHQ5LFDQjdWcaVQnJl4yR8gMOzADnUchFAyEvAO/dPUi
         g/lA==
X-Forwarded-Encrypted: i=1; AL+hErEl06FGVakXOoHDVn4IapydS34hLbCyCD7f2ZmemhkneniqXb7RZr83B/wT/GzmdI6xPc6g5HrSG4Vwz/FYIPOG@lists.infradead.org
X-Gm-Message-State: APuU4Z/WWQxD3morUn/0maLPK4/Kz8tlfyPwzK8flsjdETM5lgW80fro
	WxMc54shZYq7Pg4pS5YNDUBDR1rhjMin7TW0JXM/zBlqFEOTuHAVWQ1Bve4jkX38nofX1mQm5SL
	nD4mNKyYwDZ6k6QkgDingmmyMpOKifbI=
X-Gm-Gg: AZFdTZd+ucnTLt08iv9oE5AHcrpyishscggWhWFuNTkY5TkMhXEyqpLQT4dH/Vt3NSy
	UemmfGKtoH7TfEdLfc1pQ13WvdM3bNp34fqUGFeUndUpfsbebQkmz1uaFK32Ov+MrQ8T932uVuX
	8iFaXpBemF9EW2+75rbKfctjU9htTcBrUBArSFhI5qoM3J+ik0+qqL82rlaOvwa4lLBoRfje+qr
	xvmDsiMdZ40KTrxQj1U0SX69APCO7GPOohDvDFLYiw3n1LO3S+J6VOW4S8t1lIEgjnzrnLrMu19
	/7v33/B5s3VJHbG0y79LDQpQXj6Mi0e3DAjjpZKPJAjVF7O/ziF4dHxssU7AYc8gXjtvTo2trAB
	RpY0ca6V7RluB6A2MwcDIgKxqMf3txUU6fFPoaB3TogYT+jV4gG4eFLII0Onoxzn93On9cenNPc
	9ZAy1y5SYnKCwhTbZsMhkIlmGAwpHu5bB+55ZnQp0Ysn2UVk2SRrzzfAnU80J/W2ZfkXEQIM+r9
	roiRB3fZqE/zFSX+rCLPibjeboXlsgFkQh/NiLZQGj0crLY9M14DySv3r64dH9Hh+iC5wo=
X-Received: by 2002:a05:6402:94a:b0:6b8:8146:a115 with SMTP id
 4fb4d7f45d1cf-6ba37c7c39amr18425157a12.2.1796074964108; Mon, 30 Nov 2026
 13:42:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <3ecb745f-1d81-4f8d-90bb-2af00c8a99ce@broadcom.com>
In-Reply-To: <3ecb745f-1d81-4f8d-90bb-2af00c8a99ce@broadcom.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Mon, 30 Nov 2026 13:42:32 -0800
X-Gm-Features: Aa3M54qlUpFsmdGsPxD2EWPzgtWXgb-_2liFYr3sAD7ZDPfMhhkRQL6OxZaQDHg
Message-ID: <CAKxU2N9HOiGmMCXwrr3JK-QrQ+ZtKHni0ySqsS8wDSgA9Jxs0A@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] ARM: dts: BCM5301X: describe switches and use
 gmac2 as the CPU port
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Hauke Mehrtens <hauke@hauke-m.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_134246_937332_31940F30 
X-CRM114-Status: GOOD (  26.54  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:49=E2=80=AFAM Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> On 11/20/26 16:25, Rosen Penev wrote:
> > This series describes the switch on fourteen more BCM5301X boards, make=
s
> > switch port 8 / gmac2 the CPU port on the single-CPU-port boards whose
> > MAC address can be assigned to gmac2, and disables the GMACs that a
> > board does not use.
> >
> > Patches 1-8 describe the switch ports on the RT-AC56U, RT-AC68U, RT-N18=
U,
> > R7000, EA6300 and Phicomm K3. They also set the WAN MAC address from
> > nvram, so userspace doesn't have to. The EA6300 and K3 get an nvram nod=
e
> > for that. The port mappings come from OpenWrt.
> >
> > Patches 9-19 do the same for the R6300 v2, EA6500 v2, R8500, WZR-900DHP=
,
> > WZR-1750DHP, WXR-1900DHP, Archer C5 v2 and Archer C9 v1. The R6300 v2,
> > EA6500 v2 and R8500 get an nvram node and use port 8 (gmac2) with the
> > MAC address from et0macaddr (et2macaddr on the R8500). The Buffalo and
> > TP-Link boards have no MAC address described, so they use port 5
> > (gmac0), which gets et0macaddr through the SPROM fallback.
> >
> > Patch 20 is a fix: on the DIR-885L the nvram MAC address has been on
> > gmac0 since port 8 became its only CPU port. It moves it to gmac2.
> >
> > Patch 21 moves the CPU port from port 5 (gmac0), or port 7 (gmac1) on
> > the RT-AC87U, to port 8 (gmac2) on the remaining single-CPU-port boards=
.
> > Port 8 is the switch's IMP port, and gmac2 is present on all Northstar
> > SoCs. The nvram MAC address moves to gmac2 as well, and the R6250 gets
> > an nvram node for it. Boards whose MAC address only comes from the SPRO=
M
> > fallback (et0macaddr for gmac0) stay on port 5, since gmac2 would read
> > et2macaddr instead.
> >
> > Patch 22 disables all GMACs in bcm-ns.dtsi and enables only the ones ea=
ch
> > board uses. Boards with a switch node enable the GMACs behind their CPU
> > ports. Boards without one keep gmac0-gmac2, because nothing configures
> > their switch and which GMAC carries traffic depends on the bootloader.
> > Boards with several CPU ports (RT-AC3100, RT-AC3200, RT-AC5300,
> > RT-AC88U, WXR-1750DHP) keep them all.
> >
> > Compile-tested only. Every patch builds, and dtbs_check output for all
> > BCM5301X boards is unchanged by the series.
> >
> > An AI coding assistant (Claude Code, Claude Opus 5.5) was used to revie=
w
> > the series, write patches 9-21 and parts of 22, check the board
> > descriptions against OpenWrt, and draft the commit messages and this
> > cover letter.
>
> Thanks, I applied those to my "next" branch which will get into
> linux-next, will monitor and submit that for v7.5 inclusion if all goes
> well.
Great. I found an nvram config for another device:
https://github.com/openwrt/openwrt/pull/26862

I'll submit as a followup once this hits linux-next.
>
> --
> Florian

