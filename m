Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF8C606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jLlPEemB;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=zIPKGjoL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=; b=jLlPEemBzssNbl
	i/hxuCoyN34oPlalPAw8gg7Bxt7itdF69XR4Kx7ZzZtnm+FmnkgchXwZ4EAcXIr4lfz84QFHYqIY4
	jJqUbDvfdER77NXQ5C3VmG0zZg6fLDi6X+cITegMqrjyFke2l8uRfRjOtmN5BfyJWAQa2qRe3WXKi
	kc98+D2LKjLQyijZEOCtGIPZVFcMcffYrWZEv1nudPeGI5rKbnrW6UvzCV0S0Gxpa6tZrWcKinWMF
	CjA27pdx6JJwtX0rw5e21EEUqVdIh+mrT5wHhh2i0Nd9E/dRXUas+3MlNBP0fn4nKf+/n4U5jnT1+
	ktxFt6rI0jyy/9Y2qlpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZToj-00000000VL2-1jtn;
	Fri, 04 Dec 2026 13:59:17 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZToO-00000000VIz-1jyD
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:59:15 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso163908966b.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 05:58:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796392734; cv=none;
        d=google.com; s=arc-20260327;
        b=YV3Dj+dGicXbl4+0hbc+gMZy7SEvwyjY8Mqj6oJaur8QXHtt6kEj5UholxB1rRxISl
         HPHOBwetvMy/v0Y72ozoFkWjxb/zQu7r7TidUGD7DlYyRQU9T0lzySU9BPfXWF13Rr5V
         E+IuX1xprQ9r0qY60hFBvG2PMDB1NhHDc6QXk1OMuW935Ja81W52Jp001iyTx/KJgufX
         WDHeMkI2qKAtPNPpEXk2lvTHqcmwmG2/MwjYnXkGvoJJmupzEKsaRLTzY5dXiUse51bi
         ZzSFeK35kyAlwv5kg+fG/AFMsniGJo+ZqZJqODraXCBwKmIYNAyQzdl31r8FTGgjWk5N
         9S5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=;
        fh=nJa3eK7MyjQfRWpm3N+fguUiiayQTdKmqm0+rh306gQ=;
        b=g3iwIFN+IxfcHXJT9fHPNAfustDnGv3Ub+y//EDxqIn81RMl5FL3CIc+gCEmY64ACh
         p/z28d1b0bkClpNxZWe8wuW/nfy9gIzxbQiUe7vj78ODgmOBMMte0WTxJi7i7CaFXV+V
         lvaYGHDix0YVIjn0ExTxqRpKllSnkQPCgRJ7JdxIfa+aOXXFr02YeusklgGjovKnK5Xi
         hQyu2HRbVR/mbqtCO0Yr5Wzaoan92BZvcW0zVvf6ZAdvFbCE/dWH6fniiwLTJlcHcKwT
         djGkbvmTPtzJ+ksE1qlz8fd1ADbY3xXnB8yF0zOWm84OZMxh66X1OO9Qrfixv3hSNGzW
         1AHA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796392734; x=1796997534; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=;
        b=zIPKGjoLtHW7JdDbZNXhdrqTjkgzSq6jRVnjHY/5jn7+pNFxgOVhDQVPGwNOnAGmBH
         NNR7QLDHm+lIvwL/RJ/Mfhx1fbq6jM5SgW1WzwPd10rFJUQ8rKxpWoCGQtVXo83WA1js
         IR63ECBTT3KP9Vyxz1t5zTojAs8z+PT6UFKdUUMX0l8T8YXv6IL8DXa2HUYK2+70Z1lR
         XoPfMkVNsTAL+8PFA6fXzbetuIvEqcwqauKqTXsjVj182IKFv04ltA1UNXFROyfUhuiZ
         0fV1kn66Nu4F8lCnoss7YYEqhPtoKLmk0uXXiLWTB6QdQoNTGGNeD71VTVEP4ymeyDZV
         MpdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392734; x=1796997534;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=;
        b=UHXGOX+7516tOsw1i/Hs5DC22ZA28GLbjzjmAvVaDyqQaKoCEsHbxBIAExPM7sPXTk
         lgHekSKQ9Xj8VzC++XeVptpD1Wd8iyB/PdGuTpo1HGoOY2ybumWQso53scdlKlszvKYA
         OqBvHhGk+9nFVF5WSNU7FeWeR7G3PBiu8KouXsmFTxrft39sKyjW3STxOUqFxf1VMHvO
         Ef1hbut0A17p39HrB/Hk5aZBgOKJUEOR+KZ07wUW4huO0HpnSyRj+BnbE0pFEN4vgCCy
         5qPi6adk5eKVNob1aZO8U1DSAzKOxyTmf27nl1OvukEPrgb4/Y/ro2GfUJiu2aW3u4Dl
         4cQw==
X-Forwarded-Encrypted: i=1; AL+hErH2FXmSjtnjyeof7Su5fuC8NXQN3eRQGeeexIZGMBjKfLxvN59PJN3afRLCIvaYhsGQY0qEteu7cgTd59+crv/2@lists.infradead.org
X-Gm-Message-State: APuU4Z9fR2WJUnCoeyYcvKrwR1phcH2YZcznWfn+c564jbJbTyFbPfod
	jO0K8do6imIpP/j7gCbqkxYNS0LRQDtcAEjLRscC+OQp6cVVo5l7rHJkEZcOdeKZhMQ/EH/cDRA
	PBbid+yLBtzd0wMF7b8p6XEmJy8mHPOeSP3l4VdixoA==
X-Gm-Gg: AZFdTZdhLR2O9jXqxGyX4i6Ih+lFRU6PWrNQnwuNQUvOV5I53r5m72RJPM/7F9v39+o
	BIDgj8KMopySN9dJj85bkYU6K3zJCuG6RFUwToa7ouXErpX16tid1GQG0066oMXocdq2MLw+I+9
	YI40Blh5eP4UaetDpE37VLQlgd1yiRrwnSRbAdTrPnXhfUG8fX8zoGegsc/FOxqpJsV1BuPmyci
	lCT4E9o1nOw4HiC2FkB3RpzToacm0BIU8et3JrQiFtL9RtKnrd02SUKG5TV3NIqRlM0yTfQUsb9
	gQDIrzaElH6lIHpfpSoQFU1Un7VtRlzo3po9T4R/xnmOWyjw6UZ4Rgo/Tf/yOTV6TMjQ2jxo6Kn
	zCtDuBHhjPEK65Jmif65j3mbUwXDEtlz0ZYc35vpSSujFRUE7DMY1tqA5G4t2v8MMTNqB
X-Received: by 2002:a17:907:3f9a:b0:c52:5646:aea2 with SMTP id
 a640c23a62f3a-c5261a3b3d3mr129569966b.7.1796392734391; Fri, 04 Dec 2026
 05:58:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-rk3576-phys-v1-0-6382cd14e3dc@flipper.net>
 <Cu3H0uEZRa63R-pg_rJRCw@sntech.de> <CAKTNdwG470DfHBHOxsDs=dtoYT6_DHCEnYLuq9s1PmHn5mOKiw@mail.gmail.com>
 <AXdsrwhBTt6858K1mivVWA@sntech.de>
In-Reply-To: <AXdsrwhBTt6858K1mivVWA@sntech.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 17:58:43 +0400
X-Gm-Features: Aa3M54qX7g9W1O7WvTjClNIvWv8G7Lw6CaT-_pZpx28hfQIMlFmKAV-4pXIpTJU
Message-ID: <CAKTNdwE6qYhyXkpMUV9U04X28Cbb3j6PR1nx3a-vZYq6Vo+jog@mail.gmail.com>
Subject: Re: [PATCH 0/7] arm64: dts: rockchip: Updates to RGMII PHYs on Sige5
 and NanoPi M5
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, John Clark <inindev@gmail.com>, 
	Detlev Casanova <detlev.casanova@collabora.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_055907_871989_03A1565C 
X-CRM114-Status: GOOD (  22.65  )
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 5:48=E2=80=AFPM Heiko St=C3=BCbner <heiko@sntech.de>=
 wrote:
>
> Hey Alexey,
>
> Am Donnerstag, 3. Dezember 2026, 15:54:17 Mitteleurop=C3=A4ische Normalze=
it schrieb Alexey Charkov:
> > On Thu, Nov 26, 2026 at 2:08=E2=80=AFAM Heiko St=C3=BCbner <heiko@sntec=
h.de> wrote:
> > > Am Mittwoch, 25. November 2026, 22:58:09 Mitteleurop=C3=A4ische Norma=
lzeit schrieb Alexey Charkov:
> > > > On Thu, Nov 26, 2026 at 12:21=E2=80=AFAM Heiko Stuebner <heiko@snte=
ch.de> wrote:
> > > > >
> > > > >
> > > > > On Fri, 20 Nov 2026 14:48:08 +0400, Alexey Charkov wrote:
> > > > > > Both ArmSoM Sige5 and NanoPi M5 boards use the same Realtek RGM=
II PHYs
> > > > > > which currently share an issue preventing them from enumeration=
 unless an
> > > > > > earlier boot stage left them out of reset: at power-on, their r=
eset lines
> > > > > > are asserted, so they cannot answer an MDIO probe. Until they a=
nswer, the
> > > > > > OS cannot look up the ID to match a driver. And until the OS ha=
s a driver,
> > > > > > nothing releases their reset line.
> > > > > >
> > > > > > [...]
> > > > >
> > > > > Applied, thanks!
> > > > >
> > > > > [1/7] arm64: dts: rockchip: Describe NanoPi M5 Ethernet PHYs by t=
heir ID
> > > > >       commit: 693e0c4f00389a097d710577ed5c24c4ac3f75a7
> > > > > [2/7] arm64: dts: rockchip: Describe Sige5 Ethernet PHYs by their=
 ID
> > > > >       commit: 5d839ad9553f90c727157c45471a911f64cd067a
> > > > > [3/7] arm64: dts: rockchip: Drop NanoPi M5 PHY reference clocks
> > > > >       commit: 9c83b53e6c858a9a8f00ca82ecd1f46d2d723b70
> > > > > [4/7] arm64: dts: rockchip: Enable ALDPS on NanoPi M5 Ethernet PH=
Ys
> > > > >       commit: 620ad5b09bec5abd83d35bf23c1af1fb68eed80b
> > > > > [5/7] arm64: dts: rockchip: Enable ALDPS on Sige5 Ethernet PHYs
> > > > >       commit: e48f1d304f7b69b47c6f98b701aa6f8c84ffbb9a
> > > > > [6/7] arm64: dts: rockchip: Shorten NanoPi M5 Ethernet PHY reset =
to datasheet timing
> > > > >       commit: 5efab9e7c28448f6035e7216255f7b76b28ff97b
> > > > > [7/7] arm64: dts: rockchip: Shorten Sige5 Ethernet PHY reset to d=
atasheet timing
> > > > >       commit: a2a390e7fa9e73ff07d2a9fc002114e299483202
> > > >
> > > > Would you mind dropping the last two patches here? Sashiko pointed =
out
> > > > that a later revision of the datasheet prescribes longer reset timi=
ngs
> > > > vs. those in the revision I had, and with those in mind it's not wo=
rth
> > > > the churn.
> > > >
> > > > The rest should be fine.
> > >
> > > I've now dropped
> > > a2a390e7fa9e arm64: dts: rockchip: Shorten Sige5 Ethernet PHY reset t=
o datasheet timing
> > > 5efab9e7c284 arm64: dts: rockchip: Shorten NanoPi M5 Ethernet PHY res=
et to datasheet timing
> > >
> > > force-pushed the branch and re-created my for-next branch, so they
> > > should be gone now :-)
> >
> > Sorry for the back and forth here. I've just run into a Sige5 board
> > which carries Motorcomm PHYs instead of Realtek, so patch 2 breaks its
> > Ethernet connection. It's revision 1.3 and the schematic still names
> > RTL8211F-CG (like the one I have on my "main" Sige5), but apparently
> > ArmSoM swaps them randomly.
> >
> > Could you please drop "[2/7] arm64: dts: rockchip: Describe Sige5
> > Ethernet PHYs by their ID" and "[5/7] arm64: dts: rockchip: Enable
> > ALDPS on Sige5 Ethernet PHYs", too?
>
> dropped now. Hopefully that'll be the last changes :-)

Fingers crossed, touching wood and doing all sorts of pagan rituals to
make it so! Thanks a lot Heiko!

Best regards,
Alexey

