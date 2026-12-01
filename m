Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9516606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v20El+Dr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tjxw3Gge
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V/gGV7+Y0iBxxjOaC0EbVpkn3Wo0bCpXafgr/LWmp/8=; b=v20El+DrlH3f4yD/Vf7gkiStKW
	luA4xHryM3P7IQ/BVDQYk7yxK/MmbeGvoXkSBLFfg38TlCdtmFl6hKobBEN8ZEFlJFvG12O8PiwxC
	jX3yzTYeoFsu5fBOjicBVT1phL+6A9coe5VABfTnkPmEOT2SII988osWF6tCNT0jcEqPYLErrPXuz
	mczqVEudRPjCwt8rpQIDN4Fq9kRtwE7XHweciPVqaxcIAD4RGxyRtgWQYsbgE/X97L+QDKdufcwB3
	KllYSb5nDNUl4YbCOIdEEaXNpGAVOdjHQLjzrMN6dQYRRmDYFcgdg3syBHyPI4Lbgc1D2wprbTut+
	OnzC+QgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRqx-00000008xqg-40yc;
	Tue, 01 Dec 2026 17:41:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRqw-00000008xqD-0MLy
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:41:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5781E452F6;
	Tue,  1 Dec 2026 17:41:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5126F1F00898;
	Tue,  1 Dec 2026 17:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146877;
	bh=V/gGV7+Y0iBxxjOaC0EbVpkn3Wo0bCpXafgr/LWmp/8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tjxw3Gge7h6xOCTWM1Qfio6SNUdrugXbLajkcKKzProOPkfZNOwNaDTssNi2yHksh
	 infPXecGp0UDnw/wUJJMuWGflBhW2Foa5YfCtq9dKQllRnb3HT1p8Qvjnxoveyj8Yb
	 gYF9ZobNdbAvKPfqH6nV3gHjTMaZV555BxxmvVL8lXNZfTmVs9mM0NdlpEnvrX/l1e
	 7PVVg6HVSNlTtVRyDDlqLIr4NPUYQUxYHF3SXJkQz1a0ChVxaTE6VPcpReTisdhiOl
	 HuWZzoCH9i5IJPukxRRjX2vO1E61MI7JvzKe5y5hEE02SoBfiIimnpbEzoecz9/w3D
	 43DCwf6aLZHUQ==
Date: Tue, 1 Dec 2026 17:41:08 +0000
From: Mark Brown <broonie@kernel.org>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
	will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
	ruanjinjie@huawei.com, liaochang1@huawei.com,
	ashok.raj@oss.qualcomm.com, maz@kernel.org, kas@kernel.org
Subject: Re: [PATCH v3 34/44] KVM: arm64: Propagate ALLINT masking on
 exception injection
Message-ID: <9d61b044-d0fe-45d0-a2bd-47efb981408a@sirena.org.uk>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-35-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="NmWJPwUNT5vnjy43"
Content-Disposition: inline
In-Reply-To: <20261130155506.118408-35-vladimir.murzin@arm.com>
X-Cookie: Teutonic:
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--NmWJPwUNT5vnjy43
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 03:54:56PM +0000, Vladimir Murzin wrote:

> --- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
> +++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
> @@ -1726,6 +1726,9 @@ void inject_host_exception(u64 esr)
>  	if (system_supports_mte())
>  		spsr_el2 |=3D PSR_TCO_BIT;
> =20
> +	if (system_supports_nmi() && !(sctlr & SCTLR_EL1_SPINTMASK))
> +		spsr_el2 |=3D PSR_ALLINT_BIT;
> +
>  	if (esr_fsc_is_translation_fault(esr))
>  		write_sysreg_el1(read_sysreg_el2(SYS_FAR), SYS_FAR);

We also generate SPSR_EL2 in __hyp_do_panic(), I missed that one last
time sorry.

--NmWJPwUNT5vnjy43
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsPBrMACgkQJNaLcl1U
h9CyVwf+IawX+ny34H9S1lGnr/prptckfvXwLn3ekMZot1SjGrwOWAEK6CfZfAqg
GmYcOgytsVJXL/VFR0rbBzBjOHTM1VLjkgDfwX4wRN1/QP3vxm21h6Hu4pkaqz8n
SMBT1Opjqr8KKjL37zV72mja8dxPzWUfIpo6yZxOmfRaO/dzCyDyOozUMeUKdvqq
LRDsalRxIITk2vb0Bq11DAiXYbELsuU8KImXqAFg52X5L+d+Rq5Wx574NIPt1MIy
uNlRaHykeKKKtnKuufMBksy6NJ/84dGlCMWv8Faei1D3Qa/d6j4885HYZJPGzYVR
a0xz8r8O7uY0MtDXwgN26ZkbhWzjJw==
=VrYR
-----END PGP SIGNATURE-----

--NmWJPwUNT5vnjy43--

