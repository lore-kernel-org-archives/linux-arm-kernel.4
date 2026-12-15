Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FD8606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eSct3O6o;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=HJdTlmXv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:Cc:To:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OAX2WIS9ZxAWuXaIFMruRXuFEBATQIY+/JPLsD1WYkg=; b=eSct3O6oJYgtTP
	yIAalyj/hS8+FkBtvcunKH4APYi6tqX2LdEsnPpAFYm6VWS57irECW5ozjCOhiZiSAdksyR+nOyv+
	KdkLK18sy8oU3SJD3lpraPmLSc+ihM3rluEgi8KCG0L2y4r1eJKYc6VLzcjJAHjUKWNIoLAymX1RC
	2EKqdJqq+QZRLdc7ik6defpN6d619OtXTKcgZLxBLlnextFCpKNMESS24jweosa8aGxqjVb17i+br
	vV4PisXLnhqx5fOu+6cbVdlqxzOyc8ilfJSAaFTeBRxcmLIGdrNQgj1+huqZZkGsiN2nabGdRGn0c
	PCYIHgCB6+UPxhSyT4vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT0D-0000000AkXL-0IA1;
	Tue, 15 Dec 2026 13:55:37 +0000
Received: from out-114.mta0.migadu.com ([2001:41d0:1004:224b::72] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT07-0000000AkS1-17cU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:55:33 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=HHdAINh0LDYoNbb6qV4wehdfFi9MTrQ31EFet5qDWLs=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797342928; v=1; x=1797947728;
 b=HJdTlmXvaUVa6h1qYE50hyuhUW6Za1nxNAx8DnqoluBnu53TjmWPO5XHpCTSr+VRJTrvp7Nu
 Ye4IJNvRxdxjSW3qUOYCpF3TndaQ4B9D2Gmu6Gy97O6m4w2Fj59tk+4ZIPvN0EEo5AKFX08BZVE
 yO7b7AvzkZowXzp74q9ZoAclfGlMR3QjlL4DhbzYUll0+QbhGzF6MKIeQcKNTZA/UC8J8QwA9it
 EkO1K8nHYISqovn2Al0I6cWsq8Fx9Ew8by+2OqrpBAOrRfLiMPgbNLnZmOEOwmGXoUnKYkSwKl+
 J3m8Bc+khXIJ9GWClIJ8Ron2ARYn7Af1YZtbSr5EbGITA==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 4599aed80137ba25;
	Tue, 15 Dec 2026 13:55:26 +0000
X-Mizu-Trace-ID: 4599aed80137ba25
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 14:55:24 +0100
Message-Id: <DNLCW4U78UQZ.1WZDPJMPHZIDH@cknow-tech.com>
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, "Freimut Diener"
 <f.diener@pengutronix.de>, <wens@kernel.org>
Cc: "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Andy
 Shevchenko" <andriy.shevchenko@linux.intel.com>, "Pengutronix Kernel Team"
 <kernel@pengutronix.de>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de> <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com> <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
In-Reply-To: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_055531_691798_E0B93CEB 
X-CRM114-Status: GOOD (  14.50  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 15, 2026 at 12:47 PM CET, Heiko St=C3=BCbner wrote:
> Am Dienstag, 15. Dezember 2026, 12:23:12 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chen-Yu Tsai:
>> On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengutr=
onix.de> wrote:
>> >
>> > Remove the DMA properties inherited from the SoC device tree
>> > to avoid unnecessary DMA setup for the designated serial console.
>> >
>> > UART2 is routed to the debug UART pins on the GPIO header of
>> > these boards and selected as the serial console via the
>> > stdout-path property in the chosen node.
>> >
>> > The 8250 driver deliberately disables DMA for kernel console
>> > ports, resulting in the following warning during boot on the
>> > ROCK 5T:
>> >
>> >   dw-apb-uart feb50000.serial: forbid DMA for kernel console
>>=20
>> You are pushing the operating system's decision into the device tree.
>> Doesn't seem right.
>
> Yeah, the description is about a kernel-issue that is not hardware
> related.
>
> Also it seems nobody has reported that UART/DMA/flow-control issue  [0]
> for the RK3588, so it seems they also fixed that nowadays?

I may misunderstand it, but AFAIK the above kernel warning is always there
on all of my devices. At least when using ``console=3DttyS2,1500000n8`` in
my cmdline ... which is essentially always.
Never reported it as I thought it was expected.

