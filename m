Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14317606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XLUfohN6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vj+hlCud;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bc72n7aM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4R9l1dTRz6ZCRNoWvIyd0HsmGxUOwcAx7RXU1FC/oFA=; b=XLUfohN69IIxeO6nXmksgwA2sb
	9PE9HpEQInQ5w+0K+tEH6LvsdRDS97UcgvpmesriJV7SlN1GmB8WK867uzJYssANDz+5xFPRVELpD
	LCJkUwqUgkzDcDiMGE+s+iuwZamXo5Cr3frsrirA8KH6W5w8qR+jpLms4gSjT7WW+A/j79bEJ6PT+
	xYcNr+3VLZ8QlopEUvcryl3bbQru8D6behx3IXaRKibtA/wz55oPy5bNOw5LhGt/wAdDOFvNNUxSx
	frT54BR1NggCWFElbnAc8d8nAR0BUslAY7ywJoO8B0fBzWl23JwY1cHKP7kN/34FP/IUthS7TP3T+
	VTuT3mUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc1j-0000000EgeR-3YjN;
	Thu, 10 Dec 2026 11:09:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc1h-0000000EgdJ-0KyT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:09:30 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NmJm097734
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:09:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4R9l1dTRz6ZCRNoWvIyd0Hsm
	GxUOwcAx7RXU1FC/oFA=; b=Vj+hlCudniIiJarPZaogobhR6scHr9VHgvzig5Ir
	Bs6UCbqz6Su391H9n2QkJpOiGHOyptGVenjuscyKGCutDm64NOL2Md5FLrhEZXwm
	K7AhLZhXPl01uZOd70AyR9V0NW1zHd0xGZ3btcK4u8JxwxsrCU4D+qS/Q4wESokd
	KCNcgzudZqJn91pF6BwantY/g50LEr0b7Mzx0PzccSPb24rfoQpwYJLuzBdESCtC
	GNVO5TI0DSdwN2NlIBIqsvIF4nox/b6/XnjTjjyVTRfoNzD9gjntTKliYqwOpZA4
	Km8+X9endBKdbPzmByo0IGwStPzT3ub7uRNtI1e4GJStCw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggvm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:09:27 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc10da5ad4so433898137.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900967; x=1797505767; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4R9l1dTRz6ZCRNoWvIyd0HsmGxUOwcAx7RXU1FC/oFA=;
        b=Bc72n7aMY/VNE4DDx7zMb92fQIxYcJ9rPmZqwohRTwWqgQR76TOZvhk0LeP5rcHbNV
         jnC90u+4YxKHxjgp7LyjknaWVamOLqCh3tzCOhBBnPnopACsBNgG0MEwbSX94vNRpx97
         4CsXSkmVzh+0+lOWGEypTDGPzgMLVASt88OzLL3f9hHQp9VrC8S1nAD3XjDf79bhJKz+
         aEJcwaab3axkO/+OUUTNne4YPHdibnuD90l2eMQIlkrlX4bdYs+ptaLiL4xV6HkOL9A7
         KaZHlEYCCoazlsvk9VLk6r4yNhbwjdf+Ob0VYzchj26BMXElZV2WvkR1+irri8jkYGn7
         YQVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900967; x=1797505767;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4R9l1dTRz6ZCRNoWvIyd0HsmGxUOwcAx7RXU1FC/oFA=;
        b=SVo4bhnJ0ceMO7pv0uJ9bKyFkICPg6gJ11sDdkisApOZd78mmLgzeYrvagdEOtlYwA
         PC2RYdtxD7hMsS81a8U4Jm1L12w7dhPKmZ+KCOPkhNCV2OLAIKIKsnIwnHOicvd49KgM
         vM0RZEyaEBAbGZ7MD1V+EMAsKdjcyEcZSCymnxPxhtiDGyRprsxHaPrSk21DdItwykYN
         ILQfRlOdE+YwTR1kCqSlO75fZtTTO80im7BWdXjXggLkN4gltZNU1+MKY1aCuI0hXk+G
         0yCv90YrkgPC669fUG/sHxSh11/K3uPfhy4mpDMZSodje5CqF7WEoD+WyRPtZTFUXvCM
         k+Zg==
X-Forwarded-Encrypted: i=1; AL+hErFg3RADAlV8UMqMb7KU8Vfuyk1tvPdEzveBvnowMIQvyPa/ZOZGomP3VaTbaOY7bbAi9zMhQpPvyL4ppt6/uyk1@lists.infradead.org
X-Gm-Message-State: AB4q+uH1qG++07yngFbChxuhJMMvXcwGgiXyaSOFF1hBuWfwPAr4VPxh
	Fps1fxTEZqeA9KtMH3x46LKFdbClgdYasz7rD5r6ASKdY5LiT+dJdBahu/uFdFr5oGLotx4a38J
	rxkiAKaph7IkhYiTDkv9fdhhuBZrtJKfy7SvZmI4SlpdcWqIioF9DikCQP/3zvN+X6TtnjooOEw
	vICQ==
X-Gm-Gg: AZFdTZeybsvFtKyWN4i+udSVeIRXy8aytNRDrcUgq8OjV2YbNqthu+wcoeUPfcol8VF
	bX5CSpeUEtbP1Dw6ped7Uye/prM6ruJFXvhiBR8KInf83zLTXxy0pT6v46Wz3VezIiqjPS9E+x0
	BLADYlmLnzHO38/93Nm73T6FLFtQO2CVR3vujYpCtEfHisgmLGQPUsdpgo3iQo4cGGHtcdUBM/S
	tks7i+PjN4HJbpqUvgmapKzgSIaStCyL8EFSH0IcZobWCjWWiPSY+1u9aBC1YKiAEXsHh90XGba
	7bw955daVoN8n9U2s0c4M5yO3fcLpRurxqxlLxLcRgHAaar9ViWCbuIOW3lU4hTeJvKf6l/mPId
	XKN4GBLZqxO3/PFbG8reWxswHP5D8yNxpOmWHdfMaLnP8NKxFEPTByn8opgXJoOg=
X-Received: by 2002:a05:6102:6890:b0:7db:451:6348 with SMTP id ada2fe7eead31-7db48e982f2mr2921944137.8.1796900966615;
        Thu, 10 Dec 2026 03:09:26 -0800 (PST)
X-Received: by 2002:a05:6102:6890:b0:7db:451:6348 with SMTP id ada2fe7eead31-7db48e982f2mr2921932137.8.1796900966064;
        Thu, 10 Dec 2026 03:09:26 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm13305555f8f.16.2026.12.10.03.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:09:25 -0800 (PST)
Date: Thu, 10 Dec 2026 12:09:24 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev-bot+sashiko@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
        rmk+kernel@armlinux.org.uk, jacob.e.keller@intel.com,
        netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Message-ID: <axqIZGWH8rGgdMA1@lore-desk>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
 <179686467423.3148.4449783753922969804@kernel.org>
 <f9738396-9933-4df9-8f9b-95e79b84430d@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="hFT+Nmr3awUViw3Y"
Content-Disposition: inline
In-Reply-To: <f9738396-9933-4df9-8f9b-95e79b84430d@bootlin.com>
X-Proofpoint-ORIG-GUID: ANUN90CTHE8Q6pW17Luvtl9mTw0BfFWb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXwzra6bF50+TN
 55oDRAa1c00ADwW8VwKn3ugEf8TOcZfipuR7DAFtEMjDyxVIRE8XJezZ1zo9qjZ4YBHQJdIdwCR
 DfDZzTpOlFxj9lqzxmx55PDIs4PgLBlOBG+xevGFcAA1stEUQvOEORU+hlTmXQM8WImZTPMYzFu
 27/7pnSiA+pNoGO9pZTq996otG7H8TzXAHtR956DN3pb0R1zCdN/T4SHpnJ0pbsyZJpVyfUgerj
 W23CWOh7WM6qu2q+BucMigceyFggWBA4T7Ksk/dZPxpT/x5wAgSwv7VnkwHqQ3kHxWj2a1pcrj+
 NM98M/osajLN9vJg2FsO2WTRZhsd05oSTr9XGSmrv1UIMYlGuOlFKsc9LIfDSNtYWa7iUrINdcq
 60FKQilwq89lKF57SB5iUXbbRl1lvoXAawEShkeN9DUq5TXXumngVi32S8g3YBr0NpzZCbPHCz2
 gcxUCl0iokhOtHhbC0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX8n2e9ZgQvkZj
 q6Ws/Z950P0AHBggWsou0i+h50Cz/2PlkhghZiGKVoYv67JeX+Bl+XvID/QXt+w0tCdsEFZPYrj
 Quk9z1O5zOHUFS5NzqxieESQ83JZtH4=
X-Proofpoint-GUID: ANUN90CTHE8Q6pW17Luvtl9mTw0BfFWb
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a8867 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=mHaswUVHAAAA:8
 a=VwQbUJbxAAAA:8 a=HQhvVHQ0yU_2DQfHir0A:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=QEXdDO2ut3YA:10 a=EyZt6MSGPHtQkxrcgokA:9 a=ODZdjJIeia2B_SHc_B0f:22
 a=q17kjr3EgrvRIzgHRMOb:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_030929_242689_DA1DF266 
X-CRM114-Status: GOOD (  23.88  )
X-Spam-Score: -2.8 (--)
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

--hFT+Nmr3awUViw3Y
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 10, Maxime Chevallier wrote:
> Hi,
>=20
> On 12/10/26 02:04, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] Four stmmac ethtool self-tests now fail every time:
> >   stmmac_test_hfilt, stmmac_test_pfilt, stmmac_test_mcfilt and=E2=80=A6
>=20
> > [Severity: Medium]
> > Does this break the filter tests in stmmac_selftests.c?
>=20
> Yes it does :
>=20
> https://minimaxwell.github.io/stmmac-ci/days/2026-12-08/series.html#s-30e=
572aea5dc-stmmac-selftests
>=20
> But, that's not a reason to reject this work though. If there's any
> issue here, it's the selftests.
>=20
> [cl|s]ashiko says to use netif_rx_mode_sync() in the selftests, so far
> it doesn't seem to be a function used in drivers, but for selftests I'd
> say this could be acceptable ?
>=20
> Lorenzo, can you add a fix for the selftests in this series ?
>=20
> Maxime
>=20

ack, I will fix it in v2.

Regards,
Lorenzo

--hFT+Nmr3awUViw3Y
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxqIZAAKCRA6cBh0uS2t
rFF3AP9BTqj/MvKx/Tld/m1uUY8lxXsCWz+SMAx7o7zBiKOKwAD/RPhwt2uIgGf0
6bQ6Cp2GRoqkrTgzpUPivHb9of23FQE=
=DaoZ
-----END PGP SIGNATURE-----

--hFT+Nmr3awUViw3Y--

