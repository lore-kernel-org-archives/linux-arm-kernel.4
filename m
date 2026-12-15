Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61897606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uTINQYxZ;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=SGvr3cVU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=X+/OY/TA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oF7Et3rHKl3Tf4wJtHUUsmyjvTv4hw1Py6oPbDRtIoM=; b=uTINQYxZn9v9Tn
	nNjdoh9CaY1sjHLtujlb7NtOir5KNJlOkVTu2kAKaIKqfLQHhc1dWLNmk7tfTT8ZbYjQHPgv+j7ho
	zHqklnLWPY7TofxecJ+0Y3Qlf021xvV6JLBrXK8esjjRcpvf83BkPvzbDScV/mGfU3bFxhnxTzdmS
	aylMTiluBpgFM9ktGVL79brvi6ax7V/Qwu5GkEp1n1VNMRRhoFJhQOFOX7roY9vLwRXPfxXqYukYL
	gI2aFVvvxWufFP2+kI4yNE1fgzgwi1cA7rY50hkiZA8lAAXUMj+UVxOlXxIfD+z4DraUPnz+fJTuA
	15fde8lR1AVc+4DpVqwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRAb-0000000AOJM-2s26;
	Tue, 15 Dec 2026 11:58:13 +0000
Received: from fout-a1-smtp.messagingengine.com ([103.168.172.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRAY-0000000AOHN-2jLU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 11:58:12 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 2E382EC012B
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 06:58:05 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 15 Dec 2026 06:58:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797335879;
	 x=1797422279; bh=oF7Et3rHKl3Tf4wJtHUUsmyjvTv4hw1Py6oPbDRtIoM=; b=
	SGvr3cVUe5++8CsgJl1tbOGAu22WWjsRbB5ZKVPWZuZbsE8z5aOymUqm7L4qUBs4
	aetLitZcZXOdHL/xNgm8XN+fHdXp0axcIJlszdEGLeLmdmpWIfS0svsvjPZpR/i2
	3u3n8vAxq6N8BTTI6RQhSjr+ZIUTQa2Tpv0sowk2PLQcO0M6J3eS//a77rfLSl0/
	lwvF6a4GAwdZ6OF1hzYkYCu/J2+yhYdvFv308YwSKiisI3CUN/1WTV8mpJlV/fce
	H839SEgjANxK1D4ENBCAPjdPtwgF/qI2l9U+4ZI9ASgHxXP2BuDU0+rehN/ZxrjT
	OnZ0YQlpyG5t23afmCFitw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797335879; x=
	1797422279; bh=oF7Et3rHKl3Tf4wJtHUUsmyjvTv4hw1Py6oPbDRtIoM=; b=X
	+/OY/TAldlqHsPSnpIC6c3+vjLb83wvuwcTalaAnEKG+Xgf++PG7fe/ELKoGKj5D
	EjeP8Tx0OwisKqS95BxnnTxezDN+xfTRt6I2Gq+F4+Sn2RyCmXCquf3+9joRAeqw
	gLWxdEBMhssosuKsxN+qtNFyZNHI1NeZwnuMLy/BGJ8mMiEOjU3ufyH3SVaW+t6H
	tVl99jYczw16aAF7WJEF725f7sKJi2XOSWE55CFGvSRZCOjDf/l6PNB9+9Pvqep4
	knUIFEmpOzyK/4KAc3iK4qqioIEWERI9Sox6jqoLHd5BhPaFNfaEMIsq/rEgdYds
	ONIBb5PfXPNaaucuqSFhw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797335879; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:LlWceGW/RBPdNj4Ww8Xtl4qjCKkECD27JFjGpiuqibmMpdd
	h+Pj3FtVKJM8SDEyyfJg7YMtlMfx424Ivm+qTe96nhs/k9AkUvUuYqY135vMBZ60
	uvHx/cug6jETTQWavjKKADA/jE0N2JzrYvrmcULOkWXbKQQ029K9vLjUQbRba3CK
	6Bbw97WZ7lI9Bu+ZPcrMWKrXeNEXQ2IskBT3kqdnn3+MPsd5TmAwI1uCdLx262Gl
	V6tmPD77I/lB0eHNcOPyx3LcQPRxVXKx84i4ZUMrZSjqUs5X9kYeZK4+T3eDfcJW
	bnHapsWC0a0zj+Ktd2Up6QqKmpTTe1l6mYe5nZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:NDn59dVnJ0luWWmlzMzmfxWqmsIBYawaV/RXkWh4nbU=:aEE19ZloDTfA8K210hu/f1VZj4TWFMHEIcvNEKCquvA=;
X-ME-Sender: <xms:Qisha8neWS6txj1qrCmibM0ownjhOi-ihtP0wceCSCHfvM2qI4LMVg>
    <xme:Qisha2pFRwVbZGJVOCd2DwtJOaNziZCueUz-EdeHbPH4WnBDQRtQhzMsul-znBLUm
    oqDu6ouP2vB7agqsSLg14FyGqgHgCY9UcOE8s9_o9CgrjgqBRq5Zhai2w>
X-ME-Proxy-Cause: dmFkZTFXt3fN9jJ+aQX5Jp3R+Jtz9+09gzl4E+c1WD/iqFCNZoDpGq8uN6TnrKqtfbOUao
    DCwjNVF9cA8BewJpoHbTQyjl9urFg10vZ+/idT92dYO9lrS0LbwjhTp7HvU6Yv6E5VTQ5K
    NKPqWHgXosbD2Z7ytz5WPeGm9L59EJJKPgAuG3WUIH2DX6Tmz4m72YOnnTS77ftwfROQ32
    lu0zi0mEx58yY3YtarvdjdeZBZCPGIhfexBBTYkhZB20HebJNgl0GXvVYvZcW1hZgCR8yf
    r1hZ+/NkoQ3uO15ZBnLhaTf7gK0c33M2UtVkeg9LNITjl6qzodNY0rShrm9hGidMJt0MS3
    Z2M/StWiKmu7pKZyKNV1QqwjPFbA4oVw21fVodeUa2DqBbj+PX3U5Sh6YvrKGN6br+j1PP
    3aydm0UtyYU9zUZv0naUh213ptoDNobSrTI37ru2RP9kxrcufFJwJNIHN3eeTN3MMvpBLF
    Z5jL234XX87fb2NlUyziD6p7eQMxXfSPrVGj7MYJgE0CMlML1e8ehftuil7a61hzt9o0SF
    BFrmG0qrV96Ze6TlnG+6ua86PN66gszl3YGwiWNs60fooXFqU1LFPX9DTEXImLBddqWTb/
    7OAgLLgAHt0YuJvFnTTG4yKuC+Ci0y3EtRTgAgHZmA29KiJbS/xJtpZTrKDg
X-ME-Proxy: <xmx:RSshax0FCj-f9czKHnPMGd8reC1EteiPnnaBzQ85YHCbmMVMjJ9ioA>
    <xmx:RSsha0e7ePXiNmUBfbqSTZ1dPe29Re9zHfM_5j4JshASgzTVbEr2uA>
    <xmx:RSsha2UY2XbBGgHPH7VkP5tDdoFQ0KczqVLtCqq0FplzSxUCO_E62w>
    <xmx:RSsha881q0BwmMBYXgUbHuDpFrC32AwKoHS4viIDPrQQ2wXFNPEQ5g>
    <xmx:RyshawKSK3M0knf10yfZjwg1hpBDuQK7t9Fu3XBBWK8N_taQ7yCDy5Eb>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id D5E2A32A009E; Tue, 15 Dec 2026 06:57:54 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AANdbBZs5zA-
Date: Tue, 15 Dec 2026 12:57:14 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Jerrin Shaji George" <jerrin.shaji-george@broadcom.com>,
 "Will Deacon" <will@kernel.org>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Cyprien Laplace" <cyprien.laplace@broadcom.com>,
 "Keerthana K" <keerthana.kalyanasundaram@broadcom.com>,
 "Ajay Kaher" <ajay.kaher@broadcom.com>,
 "Alexey Makhalov" <alexey.makhalov@broadcom.com>,
 "Broadcom internal kernel review list" <bcm-kernel-feedback-list@broadcom.com>,
 "Mark Rutland" <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
 virtualization@lists.linux.dev, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org
Message-Id: <7f1553e3-0da3-4998-b8b9-6c302c688a23@app.fastmail.com>
In-Reply-To: <CACKNADXDs2qCVdfD0EOYM_taWREiGw54fHQQq__eCEFFMOXBQA@mail.gmail.com>
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
 <43522704-a79e-42f4-a77f-f018bdbd8152@app.fastmail.com>
 <ax79TPglCJCb-l2_@willie-the-truck>
 <CACKNADXDs2qCVdfD0EOYM_taWREiGw54fHQQq__eCEFFMOXBQA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] vmw_balloon: Add arm64 support
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_035811_120882_2B584168 
X-CRM114-Status: GOOD (  14.88  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026, at 20:14, Jerrin Shaji George wrote:
> On Sun, Dec 13, 2026 at 12:17=E2=80=AFPM Will Deacon <will@kernel.org>=
 wrote:
>>
>> Completely agreed. There's no need for us to bend over to a broken
>> interface for new functionality, so please fix your hypervisor if you
>> want this to work.
>
> Thanks for reviewing the series. Before we change the hypervisor,
> would it address your concern if the hypervisor implemented the SMCCC
> vendor hypervisor UID call returning a VMware UUID, and the driver
> checked it with arm_smccc_hypervisor_has_uuid() before using the
> existing HVC #0x86 interface?

Hi Jerrin,

I think that has the same problems as the original patch, i.e.
it makes it harder from future hypervisor versions to move to
a SystemReady compliant virtual platform, What I'd expect to
see here is a discoverable device that the host provides
to the guest. This would commonly just be a PCI device like
vmware uses for network/scsi/gpu/audio/rdma, it could be the
standard hypervisor-independent virtio-balloon interface, or
a simple platform_device that gets advertised by the guest
firmware through a documented devicetree or ACPI binding.

      Arnd

