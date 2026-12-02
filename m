Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566EE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w5ejdJod;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMs3+O4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FFmZKSDBL86oaXWLHwsfJr9ZnadT4EItXl+oEvpPVcU=; b=w5ejdJodKX/yaNvQDnJwgS08Fa
	gNZ6Tu984UtsVEhW6eIVkdwgDrLCcu3lrAzPYil7zsEqiRWixwDU7cKmcwxdW7R9vBbGUQh0K4dWW
	rBO/pefSrbV41ug+nn31+ur7h+EJdIhxMY6CMXE5/7WY/eoutlbbBGZNxG9Tg6kh945EP6afaookR
	caOTL+jLTRL4WL1Whp9JeVn8z+TGb4WdkWQdbDfZ93RgW9HhuPtgfSP+ge/hcg2AM1KYwjmx1Dy2Y
	0PhE9FRnbbnV3XdUTgdXeXarjHpX2R6S8kk9HiCHcN0LsNA+J/hUUVUOgkhPTVxKSfBlwu73KUjqL
	FR2XrBOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhg3-0000000BB8h-2pr3;
	Wed, 02 Dec 2026 10:35:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhg2-0000000BB7v-27AO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:35:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AFFCF620B1;
	Wed,  2 Dec 2026 10:35:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55DB1F00899;
	Wed,  2 Dec 2026 10:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207704;
	bh=FFmZKSDBL86oaXWLHwsfJr9ZnadT4EItXl+oEvpPVcU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RMs3+O4UcVYRj4cLis1pSkqU9PXZyr6lqrq/5PIhqfA7spwSxOSshk9dWE5ih4Jmm
	 TOwBqO6khjwW8I+0Gsjv3KGktct/mrO51A5D52XMTOw9rFKtEub+foMJQvzGqZnAon
	 7IDYPNSoxnkkLxftheh+Msq5j2F93/HKIGCnen/CZbHr83SfpOLEt9lgyqxxUg76Jz
	 0U7c+2xbFg/dkfSg/kj1i16ghmbNjOzsH/fWbTKnLMFUlxEEi9KUNPdYZRpvkIFZvO
	 9ipIIh4Mx/bQvFumelI9AAVyZoSKqSOIs38+tOyJ/gUCQuKQTzXeGYNO/SAicpBC/J
	 9B5Gz+K/YHxYA==
Date: Wed, 2 Dec 2026 10:34:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] Fix Shikra q6apm DAI under KVM/EL2
Message-ID: <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Izu86IOAzaM5A+N/"
Content-Disposition: inline
In-Reply-To: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
X-Cookie: Everything you know is wrong!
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Izu86IOAzaM5A+N/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 01:25:08PM +0530, Mohit Sharma wrote:
> Shikra's q6apm DAI is hosted on the modem DSP. In the hypervisor
> configuration its shared memory is assigned directly, but when Linux runs
> at EL2 it owns the apps SMMU and the audio stream must be described and
> mapped there. Using the normal translating domain causes context faults
> because the firmware consumes SID-tagged physical addresses.

You already sent a v2, if there are changes you need to send a v3.

--Izu86IOAzaM5A+N/
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsP9FEACgkQJNaLcl1U
h9Da2wf/eBkXDhH3X4k1nIhLD+d0DhYdw24GxAclwSduZT1XEqARCncZNQ6Enhh9
icsnOnOGrKu3AaBifUKj8hDHky+7WieCK4V59RWUGMX5lSDYZbM+kpbj5Jr+uacv
VvAjy266SkKzEfVf8S7Om/YmmEUAC1J72dxtwJo+sWtzfMD+XjRT6u4RClw8VLso
Mwmp9G2ipa0Mm6Wl4wrcT8g8j5P6wt50rWvv2YAJZb2G4cyOxY56d49ug3Om+D6t
UdVIb6o2xwo0sjS8Son4qqMQQuimq8FKU9MktrJxEgXDa3v3JgE7+u4YxAVVWj8y
obQpN8JQ8jx4m38luOvhsgagZzZ4ag==
=eFl8
-----END PGP SIGNATURE-----

--Izu86IOAzaM5A+N/--

