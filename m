Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB3D606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jrtYWrsZ;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gihU1/7B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Us/LtKWqM9Py2uMe7mPhyfH0ILDMi7i0+31qscTLdhc=; b=jrtYWrsZQshcoF
	86juGzXoRWHhRp8kuRuqLj8k3kW+fkpOfspd0E/ntuiiicebzyehjy6Li80ZSQcGQRnKWsM9lCQFw
	1G/Te+iEhsjpIvNbmGczIef7qOrIQpd/BusbJeD7zLqhRjEsUxWUF4opkKg9IR0aMnAGYsBnA/5lb
	/LUNi8+7IEvhWPhq32e9hswK7P5XH2n8c/WQfMvPlAgFvqw8+f43smXR9h5p5JxGWwn6dVOTd99G2
	b4MfdTgKzco+50k9fz+3JQDfrVnrA5CrBWVXsfbMEn6kD8i9r4Y45aJLUt7hlSH6n53j9CyyyrszT
	bCrf9y3O0HcPYyqnVMuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9rr-0000000Gcty-3qqE;
	Thu, 17 Dec 2026 11:41:51 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9rp-0000000GcsM-3ijQ;
	Thu, 17 Dec 2026 11:41:51 +0000
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:b1aa:19a7:7038:191f])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 38A402004F0;
	Thu, 17 Dec 2026 12:41:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797507706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Us/LtKWqM9Py2uMe7mPhyfH0ILDMi7i0+31qscTLdhc=;
	b=gihU1/7Bnw952XH0ysFzzPWEK6qKw4qHydSCU7mJhtj/9OiOFaP20bgBh1BJI7VvH2mdER
	iRX+Dz7ThY3Aqo/7+7ykYOeJE/UK+w3fI2IngtvvAiPhb+CObmZdUDxsKjMILdMPckNjmI
	BLw44fh/hM7lExXTTW7dySzpzJWRrVlRNlAyo4hx6vOsNoPCS3n9H2rnUIRunXjmvJZA3S
	XKJwZd+IU5Kl50Ys5CWs1c5NvyxoyZMME0cExyKUOAgiHqAw1AODVAzXYnpcRMe21boye4
	8Z57smAfqdD6lrSZf/DAJ8L1z6ITgfTLatWRj69QPftRMlveMT+PtIoIawaemw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797507706; a=rsa-sha256;
	cv=none;
	b=VqUREd6jut098I2BUfwHSr6X6v1D+BTqaUYFH++sKuwP5DmxhxJUVlEabdcHHxKBD1g/l8
	x+GcrmBKcW92lfTFf3M1zSdCjuUlTspa/kH1GkpakkeNQRxd+yxiKQY8CtzMK0IBCSgwzN
	eoRge+rc0D7NXISoYyungtbGKuaclSVRCnVydkn/JPlhR+PIEDmQ14pe/xKbFEAx8TdLld
	a7pkHXHslcU4sAAv2DjAv6aR81FtaEFPyIdEAI1XF9XYTAy0nx0tRWLlY+5INzsE5C6Bol
	O1cxRfpYbi2vSgZtKts0pqJh3olvlRws9CikmjupcYJlrHRk1yCpe4+iODmUnw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797507706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Us/LtKWqM9Py2uMe7mPhyfH0ILDMi7i0+31qscTLdhc=;
	b=WCY+z+vBQ5JeBvUtdXwK5xrRWiRJ7qON1fRI6jIgSxf2NsDOTYiuN29/9dYS6k1BiNyhvG
	24dgXI/qnpOh9Yx6y16qEaVI0+5ihOqmLzVpq13HRVfK/FZ2WTtE81Ecm9VUoz+LnI9vAR
	OGQtmRGhHvD1dQ2I9+m2Md1a8PvCes04ne/O+V5kZeGQTtCuV4robLx1kwH9bFtxa7qhnq
	+uA+wQcGs9doQeM9g2SA5wgNxXCXnt3BLDN82eIWvicTe0n1hynDTlErwkGI6uRTWrcu6u
	LutC2M0j7APf158lbLje8OBPuk8DLe5M+GELmgMXKQI3Jjpl9WCIYGegMekVew==
From: Freimut Diener <f.diener@pengutronix.de>
To: wens@kernel.org
Cc: Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Rob Herring
 <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@linux.intel.com>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
In-Reply-To: <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de> <87a4m5tzwy.fsf@pengutronix.de>
 <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
Date: Thu, 17 Dec 2026 12:41:45 +0100
Message-ID: <877bh8t9qe.fsf@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_034150_070948_2F59149B 
X-CRM114-Status: GOOD (  12.34  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mi, Dez 16, 2026 at 04:19:10 +0800, Chen-Yu Tsai wrote:
> On Wed, Dec 16, 2026 at 4:04=E2=80=AFPM Freimut Diener <f.diener@pengutro=
nix.de> wrote:
>>
>> Would it make sense to demote the console message to info level while
>> retaining the warning for DMA channel acquisition failures?
>>
>> [...]
>
> I would go further and also demote the DMA channel failure message to
> info level. There are platforms with dw-abp-uart that should have DMA
> but don't have it wired up due to reasons (*cough* RK3399). It doesn't
> impact actual usage so it shouldn't alarm the user.

Regarding the second warning, if the RK3399 example refers to the
PL330 limitations discussed in 2021 [1], I wonder whether a change
along the lines of my 8250_dw patch could address this case as well.

With a firmware-independent way to check for named DMA mappings via
a DMAengine API extension, as discussed with Andy [2], we could avoid
the warning on systems without DMA mappings while retaining it for
failures to acquire described channels.

Would that be a reasonable approach?

[1] https://lore.kernel.org/linux-kernel/2163516.Xs4XyuuM7S@phil/
[2] https://lore.kernel.org/all/ayEsfsfHKgkOdvaJ@ashevche-desk.local/

Freimut

