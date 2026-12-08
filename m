Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F37606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=svIzZXl3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+7JEFbT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yonw7Ut2TQRE7qtkDaUlGn88DVDGk5pvlzjuWs5P2Mg=; b=svIzZXl3dw6aYaun5VIFepsrQ5
	HMtyCD2vn4hqe0nC8jcyjukoEARBjZ+iwT8WfnP81a3j5hFYAmhjidMSS4X3WzGJGUwnS/35dEV9m
	j9ks+ObrBrlz02mAspuOaazpp/cqlVGkxLjlIWg/OarlGdYuKtmAb8lQwCPwLIwM0VczgNdCArA09
	JxY328zs4Z9TV3+8x+PZZIwyIwNV4+fY9DTG9LJXkCsF3juDSXJae+bE2dmHRvGls8NKWrYyL9tN1
	QTvkN94POurSDpROWZkXofA17gCZTuoD5/xEo930lSb4b+0ZPs88fFCkkvisgkprbh0m82ewEO5CO
	UmkNEsgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0uO-0000000A8Zs-46yP;
	Tue, 08 Dec 2026 19:31:29 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0uM-0000000A8ZQ-1kKC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:31:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8BBCE60A57;
	Tue,  8 Dec 2026 19:31:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 538351F0092B;
	Tue,  8 Dec 2026 19:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758285;
	bh=yonw7Ut2TQRE7qtkDaUlGn88DVDGk5pvlzjuWs5P2Mg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X+7JEFbTMohND6uFOOv3WfW3p7lcYUSIY64rwIxbD+7f5ALIv3kxPtK2ZRGoEgkaa
	 EhypjM5gB3n3lJn0orMVxezqDcu2LyJnAYJxvKoteBNBOlGjZ4SSghjpAuHYktj5OP
	 YonCfbSpNR7x8LLHnX1EmlL0X/wd9o6s+W+Dd2oFljm5+6+t3SDBN/XmWp8E5xY/Nw
	 UmNLEOlvRNEfVuc3Uk/NoGJD5bCFthfni3JXLuGI0NMlphNACdCTtVo3Az0c2OsWa6
	 WGlEBvG6w99d6ASUHH4Come7ScsN0nQVrEZIpp9yM8uMDvlaLZGo5j46HNbaAYLyGj
	 KEsihtDiZS4oQ==
Date: Tue, 8 Dec 2026 19:31:21 +0000
From: Conor Dooley <conor@kernel.org>
To: Emfox Zhou <emfox@debian.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, arnd@arndb.de, daniel@thingy.jp,
	romain.perier@gmail.com
Subject: Re: [PATCH 1/4] dt-bindings: vendor-prefixes: add FFalcon Technology
Message-ID: <20261208-anyway-kindred-167c3ef8fbc0@spud>
References: <20261208073144.2257688-1-emfox@debian.org>
 <20261208073144.2257688-2-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="FO4ms4Ppqop78YTw"
Content-Disposition: inline
In-Reply-To: <20261208073144.2257688-2-emfox@debian.org>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--FO4ms4Ppqop78YTw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 03:31:41PM +0800, Emfox Zhou wrote:
> FFalcon Technology is the company behind the FFALCON televisions, which
> are sold as TCL FFALCON. TCL is its largest shareholder but it is a
> separate company, and the "tcl" prefix is already taken by Toby
> Churchill Ltd.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>

Link: https://ffalcon.com.au/

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f9..aad42b2e9 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -610,6 +610,8 @@ patternProperties:
>      description: Shenzhen Feixin Photoelectic Co., Ltd
>    "^feiyang,.*":
>      description: Shenzhen Fly Young Technology Co.,LTD.
> +  "^ffalcon,.*":
> +    description: FFalcon Technology
>    "^fii,.*":
>      description: Foxconn Industrial Internet
>    "^firefly,.*":

--FO4ms4Ppqop78YTw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhbCQAKCRB4tDGHoIJi
0qldAQDg8XbSaWONDxDayC68t6i1CWlgRf0wBXP6AOcwtCmAbQD8D8HWAVxERVSR
iDI1JOjf3YsfUQcoaY/aRNOliaZyYAA=
=GB9l
-----END PGP SIGNATURE-----

--FO4ms4Ppqop78YTw--

