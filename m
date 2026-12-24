Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C19B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 08:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DC0+Yjql;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=raNsXYmX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=77KFr9UP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=od/pcMK4cXwIYCLlhkN05eUoOO7vDHMqjvysqrMZD8Q=; b=DC0+Yjql/xt4tyRnMxZwwAGtJL
	+Xw1dqjiz9AyBfqhm2NrPHdcI+v6AuGOEsQapvOyPGcMJgjBoZDJSJu7H30xFGcJhFvGMaEu7jWIY
	XE+bg1aTaEIw0SjNuQuAvXTV5tUPxXnRaKYsz56wNiFM6dPy9/2Rzvj8LCVpKCoeUz5VOlgZj4LbK
	gOzY3FQkDhLHvST/eVIwCvEwY8Vm3J28E9/cDswNRCHLoqmWpn0Nbv9p9HRD8njacFQhBXafABZ2n
	CgmV4q0zm0IM8oLEcdFZXTZSdk5llyMLppDI723iG9qzWep/Vxma+ewFRea9voM6L+LO5qvRaMjdX
	0KDDrE1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeUe-0000000EiE2-3N32;
	Thu, 24 Dec 2026 08:48:12 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeUb-0000000EiDG-3u9V
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 08:48:11 +0000
From: Kurt Kanzenbach <kurt@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798102085;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=od/pcMK4cXwIYCLlhkN05eUoOO7vDHMqjvysqrMZD8Q=;
	b=raNsXYmXW7DrQeMAB7HwuxPeusWp/l4Py5F3NOo8fwaLwoX8GGmN3tOUVLGOXsBFbXahMX
	6VLRDiPaiCAAR1ks7c7vPw+1kQQI/rx97w62vGECLSNZ1bkV1m31QWs6fzsumje2dW0MA/
	a/w3aJhpQoASTh8c4nDBoxa20YwVw+iBDBxUEMTnkdWDacJyr9p0msX0PyPJHRRv3ZWvLp
	4OQcZKFTo2+AcI78bwtjzIvP76EOJ+h0APhn9QO2sST3G8fYIfpRa3CUMu4CIiJuAT8vw+
	FnGyEpKOCl4Ktu1BNKgiau3Ca54mrd++SEnsTr2QEpBxiW4D3GwFTR8DnS2vbw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798102085;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=od/pcMK4cXwIYCLlhkN05eUoOO7vDHMqjvysqrMZD8Q=;
	b=77KFr9UPvRLm4vKh7PgkY4mGz1ByFrj/5XWuOQNRrB9l5bBLGu4IQttOc8fofEZA+UiU/t
	DWndHmjC40q1lcDw==
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Eric Dumazet
 <edumazet@kernel.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer
 <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav
 Fomichev <sdf@fomichev.me>, Song Yoong Siang <yoong.siang.song@intel.com>,
 Mohd Faizal Abdul Rahim <faizal.abdul.rahim@intel.com>, Ong Boon Leong
 <boon.leong.ong@intel.com>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Nicolai Buchwitz <nb@tipi-net.de>,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net-next v4 2/2] net: stmmac: Stop Tx queue when
 (en|dis)abling XSK pools
In-Reply-To: <03a6c55e-1447-4a3b-8cce-f676958c4720@bootlin.com>
References: <20261022-stmmac_xsk_crashes-v4-0-15c0c750bb96@linutronix.de>
 <20261022-stmmac_xsk_crashes-v4-2-15c0c750bb96@linutronix.de>
 <03a6c55e-1447-4a3b-8cce-f676958c4720@bootlin.com>
Date: Thu, 24 Dec 2026 09:48:04 +0100
Message-ID: <87ecb7t67v.fsf@jax.kurt.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha512; protocol="application/pgp-signature"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_004810_109689_05E56269 
X-CRM114-Status: GOOD (  14.10  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-=-=
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Wed Dec 23 2026, Maxime Chevallier wrote:
> On 10/22/26 09:01, Kurt Kanzenbach wrote:
>> When enabling or disabling XSK pools in parallel to Tx traffic, kernel
>> crashes occur. For VLAN tagged frames that happens in stmmac_xmit() ->
>> dwmac4_set_vlan_tag() and for normal frames in stmmac_xmit() ->
>> dwmac4_set_addr(). Both of these functions access the Tx DMA descriptors.
>>=20
>> The XDP pool (en|dis)ablement frees and reallocates the Tx DMA resources:
>>=20
>>  stmmac_disable_tx_queue:
>>    __free_dma_tx_desc_resources
>>=20
>>  stmmac_enable_tx_queue:
>>    __alloc_dma_tx_desc_resources
>>    __init_dma_tx_desc_rings
>>=20
>> NAPI is disabled during that allocation window, but the Tx queue is not
>> stopped. Therefore, add the stopping of the Tx queue during the enabling
>> and disabling of XSK pools.
>>=20
>> The issue can be easily reproduced by:
>>=20
>>  1. Run iperf
>>  2. Run application which opens an AF_XDP/ZC socket
>>=20
>> Also add a dedicated queue check for the XDP Tx paths.
>
> I've been able to reproduce the issue.

Great :).

>
> Patch 1/2 of this series has been re-sent by Wen Yang, do you plan to
> resping this one with the sashiko issues addressed ?

I do get some hardware (imx93) in January and wanted to see if this is
still an issue with v7.4. If yes, I'm going to respin.

Thanks,
Kurt

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJHBAEBCgAxFiEEvLm/ssjDfdPf21mSwZPR8qpGc4IFAmss3EQTHGt1cnRAbGlu
dXRyb25peC5kZQAKCRDBk9HyqkZzgtfBD/0fGdU8ZeYaR5f5/Y4WlfaY7ye30uf8
Rfy7x4K5xd7VeQvn99jXi/2YAgvMfJCIuBF9R3kOaHOLGz8uj9/NaokutUjsYkJY
j/BR1FlVbVv3tc/xnIEGWF1HwtaE+y4qRCsn+PzpAZ1xNfSD++A/+9E9fakjs8nC
U8RLy1v956hCrZGcn7L2OIYiI259kff5AGoYgfB+JdEVk238IB6fCdQGKI7ByA4D
5Pk5i6Kap6qoXUj3lEjQmG+ij39JlmMLpbDkeP10XsPp68ZtRUBoxBmAHYW6chng
L/gCsaJMNR/xqmxNHxX75S/+T6xgUArtsXMXx25qY3lbJjBjaSq6ic4XIIj2hQYJ
aYO7Ztk8VxGyDCvT4KJw5y/ZnFe1UhtzFNq6slc2kq7EFPeBFAe+meLrqLBd2rqk
68MOoAAUIzVv6u9c8VLCXzF8uyjgLLwT8S0uQh27sjqH/0qdRfDn/qKKL1AXLKbr
iXL2ZyGM1MuQ4VkqPVg4yv1SVN2Gqndf24w1SGxEHMYn/v+2oejrmHUdoISAXW1m
GNTor3rBaDHmB1MGUD4H4lu8i3Ha3CorsT8X8HF4PmluP2Vr1eF89SyIqukCosoA
N4gBxFrWUeT3MRlfE6Xd4genBm8+4BIF2ilFN/nvV2uC1KmpxvL5+HQg5QrV5uUV
/QmxMRyhTsGjDg==
=MQcP
-----END PGP SIGNATURE-----
--=-=-=--

