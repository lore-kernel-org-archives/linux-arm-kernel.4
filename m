Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F254606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v0yURxeY;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vG81sE7N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:References:In-Reply-To:Subject:CC:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yAYS7M/hudZ4IeByLA1wK9X6/f4dWJUtRYNMk0a2DMw=; b=v0yURxeYIKWB+d
	q4DbmoO3pXdzGOvd+i9riOTql/3FXWjlXpZJKtPUiqh7ofI0dG6zp7eZfIkoBganfojk3sxKxiAJU
	StWO6YW4wpvy2YjqkvW6xphjq+Ii03xgZQG0aKvzeb+uBKt+Ipf7en2KObo56pPnO4tzhft+L5Q/A
	DF6ETxUWTNFCKDwX9hPWgsnVn8VBm0o/pkB4GTm36RdCcn5UjNVdGNXz6gyRO+5Ns4LZ6llFAsv6R
	ScYDULz8NaxOjjozLI6u1Z9DqCB4kjUQ0cekaT+3TgieHsdOydpMarrfr9V2sn5AXGULOWZdk6611
	Bjhgxr3yfFV6+YrFj02w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiT06-00000003gTJ-1X8j;
	Tue, 29 Dec 2026 08:56:10 +0000
Received: from out-1.mta0.migadu.com ([2001:41d0:1004:224b::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiT02-00000003gSr-0wvL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 08:56:08 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=tahOyoeLOLH0pYuWedwVh+Ogm5ZhrCcr6Jth7uwTnPc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798534561; v=1; x=1799139361;
 b=vG81sE7NCmP5asIqgY5sLGzclFAJs3EEPdisMU7KaAWHEWO+bWm2SHCzxXdgZNesutZlaQ1h
 BMDkOV6pBvxf6dFReC50wRGawoFi+gydJUHPo8nSLsJn+D4Vj6pe/7bXrg9bUuiWHRSj540IUrk
 tRbkUVJmTWEBVb7k4umkwwcA=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 5c84b51e7f4078aa;
	Tue, 29 Dec 2026 08:56:01 +0000
X-Mizu-Trace-ID: 5c84b51e7f4078aa
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 09:56:00 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Krzysztof Kozlowski <krzk@kernel.org>, Trijal Saha <trijalsaha2012@gmail.com>
CC: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>, Linus Walleij <linusw@kernel.org>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 =?ISO-8859-1?Q?Andr=E9_Draszik?= <andre.draszik@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Marcus Ramberg <marcus@means.no>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/5=5D_dt-bindings=3A_pinctrl=3A_samsu?=
 =?US-ASCII?Q?ng=3A_Add_zuma_and_zumapro_pinctrl_compatibles?=
In-Reply-To: <20261229-healthy-courageous-uakari-6a3bbc@quoll>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com> <20261226165841.95848-2-trijalsaha2012@gmail.com> <20261229-healthy-courageous-uakari-6a3bbc@quoll>
Message-ID: <5B003C25-B525-4B15-ADDD-F5970A3671F3@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_005607_148738_456531DC 
X-CRM114-Status: UNSURE (   8.89  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

On December 29, 2026 9:29:17 AM GMT+01:00, Krzysztof Kozlowski
<krzk@kernel.org> wrote:
>On Sat, Dec 26, 2026 at 11:58:37AM -0500, Trijal Saha wrote:
>> Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
>> documentation. Like on gs101, the registers are only accessible while
>the
>> bus clock runs, so the clock is required.
>> 
>> The pin controllers of zuma (Google Tensor G3) have the same banks, so
>add
>> "google,zuma-pinctrl" with the one of zumapro as the fallback.
>
>Naming feels odd - I see no "zuma" on Wikipedia as model name, so
>probably you wanted gsx01.
>

We used the names from Google's device trees. In zuma.dtsi the root
compatible for Tensor G3 is "google,zuma" and in zumapro.dtsi it's
"google,zumapro" for Tensor G4. I couldn't find a gsx01 model number for
either SoC there.

https://android.googlesource.com/kernel/devices/google/zuma/+/eb90f286/dts/
https://android.googlesource.com/kernel/devices/google/zumapro/+/23fcad2b/dts/

>Anyway, please provide in a reply the link to the SoC patchset because I
>cannot find it in my mailbox.
>

As far as I know we haven't posted the SoC patches yet. Trijal has the
initial Tensor G4 and Pixel 9 support here, including the pin controller
nodes in zumapro.dtsi.

https://github.com/Trijal08/kernel-mainline/commits/zumapro-boot-1-initial/

Best regards,
Luka Gejak

