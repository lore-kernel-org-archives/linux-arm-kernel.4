Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF89606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 20:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D1vOjc/T;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=UKHpvcGt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=; b=D1vOjc/T6mj2mu
	ho1nWhZjxkgJ5udthJTXb4ukC0QhLmHCMyYIrLrFnpBVevH9vEYpNJzZ+1jpdAgkzGQ4m/Kpu76NN
	4q9+1EKDxxbNIp90SrCSfUMsxjvlt5zwDNkBjJaMXg8sPf+4q8/BZ0ib7Mc5Li/WtS9DkGZmokc3s
	lc0rE6ZSYZFlZd/+hg7B9qXcTpjqeNq4NFl+K0mahbpZ5FZ8dgY5zXkRbOzVa/kT9zD4C5TeYqrWJ
	fUsrjDLUSy32z5928fmogmEC80bcXmstyp0UTZ8z+ztwWaUgfKKBF2PmfCgSSNatIPM8XQuVxsakF
	FDy6Tz/qveKTHd4/iyyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xee7R-00000003aTa-3hxR;
	Fri, 18 Dec 2026 19:59:57 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xee7N-00000003aT2-2qQe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:59:56 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-680b9ae988fso2336775d50.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 11:59:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623992; cv=none;
        d=google.com; s=arc-20260327;
        b=p4ACf9NFKbUwg9MlDMr+GUH3esjmuc99FvedKGe7rygIgzkx8bilJBhfEs3Oy0UJxR
         N6FWaWBZp4CVUBl3hmPg3+wYZxdf3nQ2+uVVRx8rgUKUwhIGVQQ8ALEVNnO6osDcXWGi
         i/HSjWzyc2y2Kr+1TmZpctCgOk1HB+01NTrjQqEtwWzEXh1J8OYgyKF3WsRpUXh0Ic+J
         XHH8OwsmYLJd3L7MPjjvyhK9dR0p63xCz43eIYE1UD/s1Hon1kX0Q4W86oXU+ezEu58Z
         BzcLYWud2LYQNMQJZIk8cDNIdwCbRGOVRaFW+GiD164jErD9hhd+WdT0dGxEyl30w5gM
         ttTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        fh=bDjV8yvJTwXtZHowO4PQRoo2baZtdqzF2tnKkYR8Pvg=;
        b=EJVM1dmCy4VCx66Ty3Zti5fd75qzepzVT6SaNy7ulVUmzHQtdNW7XgIFtNYur8qVv1
         pRiWeUlWOy6FS8dBWShtTnGArFKIF3H59vn4mPc9oj3qDLGoTKjw9ZTZMmqFR3hQyWJm
         QOyli2D+lMLRXZ9rHFU1r8XP6dTQp+E2VnXT2uj34POF6kUQiJRblHdE7dpVJFOmJi1G
         mqAR61PN3+fiPdqTJiNutZ73XqxS/+pGlQh7uIWS7si/HR/KkwGfj7MhJjvWvBbUb4YI
         l6OmjXi+IlMSLg6rZHGcJhhS+hztaSCHiWABQvnKm+Ypu32z6SvZIZNrqyh6nHkio3Bl
         tHKA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797623992; x=1798228792; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        b=UKHpvcGtc+K+W3fM30FC0iWK8VzjNeEM5W6u6Qsy1huSQJc9NMxq171unfe65YajOZ
         XlnuxIdRr2DnXjgKBx0oDYqwcQ3nvmWVA5lImubcQivVAQt6+RvuZPLflvssHgUyvXRA
         O4xvg8qS0yatS0QAStRHGbaFYiKMAT30rn+hs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623992; x=1798228792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        b=ELl7Q6f2wsa50BNHgqmxynQj3jgChuF1d09NjwLtO9dqpOOvXalZyRLUhcnYYP7aEZ
         nO2mPjpAI+b5AUNR1jHEDpz2PdiMcURn1PKZtiYqC8XODO72Ubeuvqh16anuf9RQ29EN
         sPH6rrRfgv2iu9PgA5FpIPHOCBiMmnb7TdMOaXtszjUK4uMMk1uf2tMdOTTdpVThPIRd
         fvYctou/p+pT/dJ8KYbpf25mnjsqP226i3e59MVYRzyV2yU8UFJPtDRXp9BecXDPFAZm
         6R4KpxG+p8INeNcjji2QsiEd5SgSLd8eXiXws7IO4DAez72576Y+/J/McAp4li5iixg5
         PKbQ==
X-Forwarded-Encrypted: i=1; AL+hErGanQjmdBuctV57LCuLGlEZnIgYIF24ZFLMWi+WC0EGCq1ysJrMZ/c4J9MdLa2WfoDqHPTapWQ4ZwKdbLcTSniJ@lists.infradead.org
X-Gm-Message-State: AB4q+uF7t/liz22n4s3DpzA+q7kU+O2nCP9vUQQNJVn1yQqt8SlNw4IV
	e2GeuvRS3beKxfTsL9FbQr7/U5GB93u1fibpJJOTDzBWUBc0oNLtjrIfTAq3WnlrvjP0uftyxY2
	jKzL4LFWHL7pfMl1PGGuOz4z2QE7rvY9109IMTOC5Fg==
X-Gm-Gg: AZFdTZf1AkrzeIsqt36sF8bTzPUrMGckDM8s/79vDySC3gxLO0MguaC/h4qCAixHpwc
	50FSvgaqYkZC8CRNqpABCAq28h2Y+Wq5e8Gg2ijMrjZIt102489mF09hNEeZPNIIf2OJ1+HeXSW
	sggT9ngqghsCHeZEvRJTGR3mVGjgoyLutmQkCZvBVKCDTEKCaMRDyMg1RfjfsSfUoLQI9d0rmrS
	hyROeFU2SDTgHfAoEKaGvZqd6HVBTANFtoG9WgzD4IcjSC2gCuqkwrnmr/N3eIZYRl7oN8bbXgz
	/rsvTDPjz2TMxsO9ZCUtttZxtA/tBMFq45Nua3TlaGLrAytvCMoUt5p0kwW/SMTeOpxExgqw2o1
	3cP0p9K/fZLmXQ3Mj7uK2meP9tOn07A6ztjlYqRvqhAtEe0/MmBWd22gShkIF1OLhsxL0EtNK35
	miOPpy44TW+9M=
X-Received: by 2002:a05:690e:d53:b0:680:6002:1846 with SMTP id
 956f58d0204a3-680bd37aecdmr2060932d50.14.1797623992312; Fri, 18 Dec 2026
 11:59:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261030171910.2822677-1-dario.binacchi@amarulasolutions.com>
 <f5ddf27a-9771-4967-a9d0-13c09f588402@leemhuis.info> <CABGWkvor=2AWC06iRvONAAPu6b8SS-JnJYmeALCYg_r4bh3wtQ@mail.gmail.com>
In-Reply-To: <CABGWkvor=2AWC06iRvONAAPu6b8SS-JnJYmeALCYg_r4bh3wtQ@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 18 Dec 2026 20:59:40 +0100
X-Gm-Features: Aa3M54rPGcL9tYSf7UVDBvmTbEdk8WNVikvOyIehReqAFA3kz6PIkCCdhlo2_yI
Message-ID: <CABGWkvoLVbO=e=YAsaf9TO0pO7L7Wk09ZsTHySb6XuFJmRpcPg@mail.gmail.com>
Subject: Re: [REGRESSION] cpuidle: psci: boot stall/hang on i.MX8MP
To: Thorsten Leemhuis <regressions@leemhuis.info>, Ulf Hansson <ulfh@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Russell King <linux@armlinux.org.uk>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, 
	linux-amarula <linux-amarula@amarulasolutions.com>, 
	Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_115955_177206_036FABA8 
X-CRM114-Status: GOOD (  28.52  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thorsten, Ulf,

it showed up again and this time I found the cause. Commit
65705b18162b is not wrong, it only exposes the problem.

On the i.MX8MP a read of the peripheral ID registers of the ETMs
blocks while CPU0 is powered down. With that commit cpuidle starts
before the AMBA bus reads them, so the read may find CPU0 in cpu-pd-wait.

This device tree patch avoids the read at boot.

https://lore.kernel.org/all/20261218195611.3026387-1-dario.binacchi@amarula=
solutions.com/

Thanks and regards,
Dario

On Wed, Nov 11, 2026 at 8:15=E2=80=AFAM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> Hi Thorsten,
>
> On Tue, Nov 10, 2026 at 10:12=E2=80=AFAM Thorsten Leemhuis
> <regressions@leemhuis.info> wrote:
> >
> > On 10/30/26 18:19, Dario Binacchi wrote:
> > > Hi Ulf,
> > >
> > > on an i.MX8M Plus Dual board (Engicam i.Core MX8M Plus), mainline
> > > c339f4010dea sometimes stalls for ~0.9 s at boot, or hangs until the
> > > watchdog resets the board, right after:
> > >
> > >   [    0.806123] ledtrig-cpu: registered to indicate activity on CPUs
> > >
> > > On a good boot the next message comes ~11 ms later.
> > >
> > > About 1 boot out of 3 stalls or hangs. With cpuidle.off=3D1, or
> > > with commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > > earlier in the boot sequence") reverted, 10 out of 10 boots are fine.
> >
> > Hmmm, nothing happened here. Might have fallen through the cracks, so
> > maybe this mail will get thing rolling. If not, I'd suggest you submit =
a
> > revert.
> >
> > Or was there progress or even a fix and I just missed it?
>
> Sorry for not following up. I can't reproduce it anymore with
> current mainline (b3dfbde62cf1, v7.4-rc2+) on my current setup, and
> I'm not sure what changed. I'll keep an eye on it in my next tests
> and report back if it shows up again.
>
> #regzbot inconclusive: can't reproduce anymore
>
> Grazie e ciao,
> Dario
>
> >
> > Ciao, Thorsten
> >
> > > I haven't dug into it much. The stall seems to be in
> > > pl330_driver_init(), so my guess is that it is related to the AMBA bu=
s
> > > reading the ID registers of the CoreSight ETMs while a CPU is already
> > > in cpu_pd_wait, but I may well be wrong.
> > >
> > > Any idea?
> > >
> > > #regzbot introduced: 65705b18162b
> > >
> > > Thanks,
> > > Dario
> >
>
>
> --
> Dario Binacchi
> Senior Embedded Software Engineer
> M. +39 328 0625246
> dario.binacchi@amarulasolutions.com
> =E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
> Amarula Solutions SRL
>  Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
> info@amarulasolutions.com
> www.amarulasolutions.com



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com

