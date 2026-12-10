Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA49606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y5hWAeTs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEU110yD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KqXYQLWGO7bYTzNmOsqZK6WfaYIQoATYQ7NIz7W3b3g=; b=y5hWAeTsFurFLG
	UTY4LNej27UFI0737m7I1bFqlH5u7hqn/qgHZil7mKiGwNza5TT5XwIuiFw5jjyd4IIWIazLuu0sy
	IEKmNsvI+UCRYUeyqUNa5HfyyPriRUuRJpmIaMOGPpRGxib+mV9tre1cVfreqoZePO4MBsfeXdEa+
	iwRZbIuJng/zlFK9jUWzXujLp+mX+KL53qoyufCGts0R5bgaJxRq0ZnRFiKX5bBSDyD/9DRJX7DQX
	L4tcmSVUt6dT43ckkbEvBBIYL9Vf19A+t5UrA4EFU2pHpe4qfERmra3W+EfUFlPnWMLJsO0y6ghuu
	Rq2lf7ahEniYQQ7IT+HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe9f-0000000FEzk-2eFB;
	Thu, 10 Dec 2026 13:25:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe9e-0000000FEzb-2Wk0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:25:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 146C4605DA
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:25:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535AE1F00936;
	Thu, 10 Dec 2026 13:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909149;
	bh=KqXYQLWGO7bYTzNmOsqZK6WfaYIQoATYQ7NIz7W3b3g=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=eEU110yD2JEQb5TaPGf2RUUiBMOYks5kfDfcewWxQ/ayMg8lr3cu6Wrls0J+Cbtz6
	 wOEYjOKU2bemdJZfrJzlrlJ0FnQH7Apvw6QaXSkViKpLtisWR0c7+3Zw81ZIQyL/gF
	 caoyTC48ZXrwWgz1cCj6dhUY2x7zsQSV3W5M3Y6j9Ed3nTOtloFb1hfWCrzkHYGs7i
	 cH0XvMFmHceKDTiHF9TToVuj6FSQAB7SZOcSPXFycmRH3fscCM71WH6ozAFUJdBJnA
	 oR1K2+r3ye6dArJ22BYu4avn2XWexy6qx4OyPqKrRSLK9Rxuu6+6ejOcDgtoo9fLAr
	 ZNHLnHowDzY3w==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id B287B1980058;
	Thu, 10 Dec 2026 08:25:47 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 08:25:47 -0500
X-ME-Sender: <xms:Wqgaa5Kt0OCVX_V0SQJuzvxcqBwTsIPncsJHHb18lfiSEPsUHhnobA>
    <xme:Wqgaa__m8a6AJM1srnnxUqav2XbQ-HrQqUfzHT4J888GmmVnijROgG2VxLc6svlrj
    4I9kF4BlphR34zKI_iri512tuLw9Thjy8MWAAjwhYr1AS5gX2hUG6xE>
X-ME-Proxy-Cause: dmFkZTFefvYbyWnmHq++WOssD1d6V2yD6Tz41tJF6fZfcsr5e3xwzxRMQVZKiaW7fCddyg
    LFPI8RUwsOfbMvjvU+oao6pFOFDPkWA59pV5aKryVSOQsIKgqDtF2hEE1K643zj0ZTZOZS
    7l/j/44cOP+FuoRmpk1f6EDJ1mN5wmpbjVJUw9ZRrPGoj017id/XE0jesbNo4hUchhYynP
    7oLamkcDa93nKwyIQ9WUfzDnWkPxGOjvmK0zWsR3RyxdE8LNPUgQ6G92NWHMng3GpSOvWm
    n/DgcYtOGE8JlWHsbUx8n6VIzNgn/PXCNqb0574POEBDx/QmWNTFyuHRbO3MX6Ko73k9WM
    KIHkcsQAmdVg6LWOE+ZNrwDWWaEem5x9tlwMeHXuRAqtWex60M2YVL4OGpd4lLzuDFhdR3
    YfVws/AFCBeByXX5zSzRXCaHM1ZA7IA8N9oS+n2QQlYAkL00DhXjqzepbGLv43USWcsVJX
    j/TnSDYBJ/rHT8KldAn2jBCnufhqPbV7cDB9sDwdKFoXF8Q4SwnxOAsXXazPzs7VbtWXXC
    f83gbnUVsX2xkc5hBNvK8hOVENzPbZ+ev5hEq6pZIznyKnoabg4donkqNOxPB9SrM0W6Bl
    CVNQTAcj3mGj6eUMEMTiIaEGUHUypFtkErKWNrpSvDL9RfpzuaC9W6d1agaw
X-ME-Proxy: <xmx:W6gaa1e48-_yNhMKhCDNttz-HW6Y0Qv5MhffOAbzo7k6CduE3ShWMw>
    <xmx:W6gaa9PEgPk7W5H8KPCAA5WQdeOf4MDOvWWNy5EOdjiTeOn9oAaocQ>
    <xmx:W6gaa1Lua4ERI0kFRUjqLw6r1i_1VcpiUSe5Q94gsxBTK5KCDFjt9g>
    <xmx:W6gaa9IiYsMjzfXLyZtJ1z0AV_P9GlLNZQbmbpEC_OFokhsdHa1k8w>
    <xmx:W6gaa_7PbBRDIZJwlyGB1FIJE_teGunhrUJhGvMcQEZexCWlwH8FpytW>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 1677832A009E; Thu, 10 Dec 2026 08:25:46 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AHHpVWGqbINc
Date: Thu, 10 Dec 2026 14:25:05 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org
Message-Id: <c74729fb-5a15-49bc-8918-0b105b88b8d2@app.fastmail.com>
In-Reply-To: <sashiko-outbox-247532@kernel.org>
References: <20261203095703.655796-1-arnd@kernel.org>
 <20261203095703.655796-5-arnd@kernel.org> <sashiko-outbox-247532@kernel.org>
Subject: Re: [PATCH v3 4/4] kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026, at 11:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
(64);
>> +
>> +	/*
>> +	 * Like LS64, LS64_ACCDATA requires both the feature to be
>> +	 * available in hardware, and the address to be on a device
>> +	 * capable of the transaction.
>> +	 * In addition, the device driver that has mapped the device
>> +	 * must have created a PASID that can be used as ACCDATA.
>> +	 *
>> +	 * For testing the ABI, check only that st64bv0 on a user
>> +	 * address gives the expected SIGBUS error when the instruction
>> +	 * is not enabled for this thread. If it was enabled, the
>> +	 * error status would be reported in 'st' instead of a signal,
>> +	 * but that can only be tested if a PASID is set for this thread.
>> +	 */
>> +	ign.sa_sigaction = ignore_signal;
>> +	ign.sa_flags = SA_SIGINFO | SA_RESTART;
>> +	sigemptyset(&ign.sa_mask);
>> +	sigaction(SIGBUS, &ign, &old);
>
> [Severity: Low]
> Does ls64_accdata_sigill() actually verify that SIGBUS with BUS_OBJERR is
> delivered?

It does not.

> If a kernel bug left SCTLR_EL1.EnAS0 enabled for threads without a PASID,
> st64bv0 would execute without raising SIGILL or SIGBUS and the test would
> silently pass.  Either verify SIGBUS with BUS_OBJERR when
> HWCAP3_LS64_ACCDATA is set, or update the comment to state that only the
> absence of SIGILL is checked.

I have updated the comment to match the code.

     Arnd

