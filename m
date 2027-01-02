Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B603606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 12:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f2R1u9n1;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=Rd4VkfOx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wj09OnLc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QXe0hE0BtwTewFiQoxO+r1eR7iinCPBv6beVYTl7JeU=; b=f2R1u9n1XMKXJY
	SVEb9iaq9+VNJrAu5QNr2gjen8jC8rzoT6pgT8G9ps9EKDfHBFqqGZz+f8JCBW9FxhGNOF2eql9Al
	7uDLBmDTUhQhN8l83U4qJk7OuPCPofC6iIbEOTe0ZwJfmhvImn6CaXVPtEpMpTnb519FZl7n1P97T
	osIJRAmRoQNKjvCSb7PNAUFbefI7DNeWeQw/8FfwL2ZnvlEQxS7MX6GRGlSJYDPJ99K2OkETbbF/j
	TYYnSam9/1bqBtBvRVQfJ25BUu6UMLvcdOIb+dU9N42fsYcsX0qu75B+LlsIQTwSLqXdtsAf3wxVy
	7V5AsG9rw04y/6ozRS/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyYk-00000002Vx4-1jpD;
	Sat, 02 Jan 2027 12:50:10 +0000
Received: from fhigh-a2-smtp.messagingengine.com ([103.168.172.153])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyYg-00000002Vwh-3G6C
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 12:50:08 +0000
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7A1AD1400284
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 07:50:04 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-01.internal (MEProxy); Sat, 02 Jan 2027 07:50:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798894200;
	 x=1798980600; bh=QXe0hE0BtwTewFiQoxO+r1eR7iinCPBv6beVYTl7JeU=; b=
	Rd4VkfOx3lswanokUbQ+QMroGtzPqy/n6aMviEkhv5xFzxLvf7n/hrWO2ifnPOVi
	iy2itGQnQxjTDOIOirmJiu8rKST6SUNDDef7JfTcJRsNOrH9eq8dP471/G5HWJEK
	p/wZcy97TatU/B1+E9c6QbhxEMhGpPUIx/uxa/+l+/mOJP4wAJ97HPiDhZiQwH0e
	7BbtPIxD48l/jhQs6pl0R2144tbvWTdXv83uxFGphbRyrazYEL2jzaLSEljJts+D
	3xhj/rJCNTD0hjae/nQkZmGnNgtp3D00poeLKa+N7ksv7XkYUIIrFN+t6bVtIO9L
	8l5dsddAopVw9A7hZxLhiQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798894200; x=
	1798980600; bh=QXe0hE0BtwTewFiQoxO+r1eR7iinCPBv6beVYTl7JeU=; b=w
	j09OnLc2NHJF9HUo1Gmr7e4rX9jTSRe3Qpaqj3DlLSl6ZYuHs5CncHJ63mQEEa15
	Y4ZWWZczPHXoMwL0jaicnBwOAp1Mg9ZhqJg9LsUUQjceYnMBoueKYtzyt1tJaK/C
	cfLf0HeRRzO9kR2qWUPhcZJWvjcLziFnZQm6SpzzcU+Xn0plCUI80Cq++mrU4e2o
	tPw6elyUwY9J2AtOQvVB6VZHKnqqIgBel1OuSHGqO6inkqw12D2osrBRNwlbIJcO
	LLpupBhkQaiYxSWiuQ1qXAN0FUV6A/To17Ki48GMDyC1186R/yR7QDv2N0srGhWx
	BkOGtS+XNUvUl34cXaT9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798894200; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:WHHPUcWBIfldbjpFRZ0NOQbSTnk5AGdDtnwxn3fg6pSSasp
	LMQp9OpseUBYkTMpb/yIomej/V4zM6n7k9lSkp/a8gazOcHJceN7ekJx+LyrAlaf
	u2/QCnrRO7vMN7mW5Mx6MTXWUD7W6jwJfyoMwBxiQHCMm99L7+EvxDzj8U1Nzfb0
	tEK36geYaGQBrSWE0s0QOjTYKWl82FjU/L9aFFVg1SpI3xo25JB4FUlodc9ad/HB
	cYmuB1iKVlG/1/zZ4iyLeUmy1FH03umt3+nghJSGcOaw9ki2J6AtjSDhW9k15R2b
	lZ4AWU+2xOfqauYnbBCC5+DtZXQgk1ic6F4WPIQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BY9Xo7azuTSn6qXsjgzli7X3rvBHPfuf99iTNRZUFfQ=:HK8jVUMrRsG18OtYIBqsIXl/du8jEu4uu0t+GohQnm0=;
X-ME-Sender: <xms:cvI4a5kouZe5OQ91DYllIV3tPwfvQ9elZAdgKPLccGnLRO1pxmVCzw>
    <xme:cvI4a_qS6uokmGEzO89utWlh2f4o1mohN_bCxA5-WdEaB6Y6Q8KDCwHACOruq4QvS
    JqKRSW5vw7wxm7a_NYaKjEgepZit8gNTyhDcUwITijeoiwlw4oFKGiV>
X-ME-Proxy-Cause: dmFkZTEsGgopr1RqaxMU6Lu0RNt5jciX1Iwv+Dll6J1jptSXQcWJtHx3jOWGlCRCvG1x5/
    bsidlwQJ4hOSBR4xaZ5lN4bRS9L+3NhXTiSFedrCL6tbp9WCMCrin+hamMvCNfzv/3N3Ks
    55peyx13GPVIzbuUeuAt9ZgQV4XArys/UCeZs7K4EIBn8/PSVVfx8wRz01bkUjIzBbMNzr
    z32fNuGabwa/h+hdD+H2R02ssvM5tvv7Az1XZvDm64GsnH9BLIj0MIKtJBLHRDXSGhE8y7
    QcdiwvgLkb7v85SudTmoNreplMwvH2TxbS7S4JGEGwVJd0MHaeZo2i692zwZwyDTEBdZGt
    xmPzeFfBtoOipt+AwJow0EBGd9oM5jQzekn6IHsRjt7YBS4L//STk1QN3V4BDM2OMaGqEb
    Vv55jio/Ow9GcvjcDFi3SsqVBm7eij2NWbIyXb59SysZ0Ts0FrnwcWnYhTzxkT7xAgcPSm
    Ls7Xnw8vKeEMPu6V6Lb2GT2sGOBPo90RIXjwzRJN7J5pbBQK4Knr/loFT6h5Dd+sIG0GGH
    nUuKVzeM5JoWg5vh5iP6qqTxjykadHFDQ8FO2T8hbOHS/BAOLcOqW68SzE/Fidvg3M6617
    dcvQUdbxAX6C7JB3Qo6y9OB3rmcE6Zic3RlSJOj/Gc2eGHSk9EzQ+oTsSHvg
X-ME-Proxy: <xmx:dfI4aySTCo7IFlSc56Nrn1K9LnYAWfedxJ3wp85XZhUuOUHLMvlg7g>
    <xmx:dfI4a2CEWzpxvkYO89Xnr2HyzAEVJgFtB10Gn2bdcj4WI3BLYm1K_g>
    <xmx:dfI4a5Lgs1EjSthG2OWEVte72Q3QDRyO8rOot9fp9ixbcVwp-6V3EA>
    <xmx:dfI4axCd1v6g_aK1idp8NKjSw509cW00z1m-PHmF77Bd34I1PqxC_w>
    <xmx:ePI4a4BwExaTSWpDt9oQKkAG-1NApHPxDsvZyQU8mLAy9tludnkFANah>
Feedback-ID: iccec46d4:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DF6C3F8009C; Sat,  2 Jan 2027 07:49:54 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AWN_UsUO6IPR
Date: Sat, 02 Jan 2027 13:49:34 +0100
From: "Anisse Astier" <anisse@astier.eu>
To: "Sven Peter" <sven@kernel.org>, "Janne Grunau" <j@jannau.net>,
 "Neal Gompa" <neal@gompa.dev>, "Sebastian Reichel" <sre@kernel.org>,
 "Luiz Augusto von Dentz" <luiz.von.dentz@intel.com>
Cc: "Satya Benson" <satya@benson.earth>, stable@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org
Message-Id: <88a551c3-e314-40ba-9aca-9cbb7ab435f2@app.fastmail.com>
In-Reply-To: <28ba115a-4665-4c61-8ec9-30af8e723a14@kernel.org>
References: <20270102110544.354762-1-anisse@astier.eu>
 <28ba115a-4665-4c61-8ec9-30af8e723a14@kernel.org>
Subject: Re: [PATCH v3] power: supply: macsmc-power: fix unit of charge counter
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_045007_108346_8B34AF92 
X-CRM114-Status: GOOD (  10.50  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le Sam 02 janv 2027 =C3=A0 13:40, Sven Peter a =C3=A9crit :
> On 02.01.27 12:05, Anisse Astier wrote:
>> This unit seems to be in mA*s and not uAh, as it should be in kernel
>> uapi.
>>=20
>> This can be seen easily with a simple test:
>>=20
>>      cat /sys/class/power_supply/macsmc-battery/{capacity,charge_coun=
ter}
>>=20
>> With 70 minutes of discharge (sleeping, mostly), I lose about 2% of
>> battery capacity, and charge_counter reduces by "333170"; if it were
>> uAh, it would mean I have a ~16Ah battery, while the current charge_f=
ull
>> of my battery is 4.2Ah. As mA*s, I get an estimated battery size of
>> 4.6Ah instead (FYI: design size 5.1 Ah according to charge_full_desig=
n).
>>=20
>> On a charge cycle of 10 minutes, I see capacity increasing by 10% and
>> "charge_counter" by "1591643"; and I get the same result: ~15.9Ah
>> battery as uAh, and ~4.4Ah as mA*s.
>>=20
>> After this patch, the reported unit is now coherent with document ker=
nel
>> uapi.
>>=20
>> Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4=
377 PCIe boards")
>
> Pretty sure that Fixes tag is a copy/paste error ;)

It definitely is!

This should read:
Fixes: 0ebf821cf6c7 ("power: supply: Add macsmc-power driver for Apple S=
ilicon")

Will send v4 later.

Regards,

Anisse

