Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94434606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 12:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1oCYaWXy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qj4Te35W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCU0cJHS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LimEewxLzl/6VMu9Lhd3Ml2frclGIkvCB5zsvZGbnR4=; b=1oCYaWXyhu5AI+4x7zF1Cy0QOK
	BwV/zwkpTLwX9LmtIF8DiKj2KbUgVG9l62jEol0DCLBY8+42I2kpkesOwiahI0ixZ91mXVzmQryTO
	P5+iBcjBmlfAdaO8vG98rluN25UAydRrNKxGm2ec69Dc+VNMWQ+eSz2AHJKlQua/yIFFxRpNAioy9
	N7QRmCZj0qM2ub/pVosFjr64C7PwiX8Y4qOfT3eU2S3/kpelEYW1Lx2MbVkKdTPmP5A6SgW2WwUfO
	UXmoMRA2riUqp0Fm/PUyMLrscc4iryCUTzyZZuBuFRSXlOqh5g4zIV59vYMrZCGYJDXNOQIWX//Wy
	n6hjs8/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaB1R-00000003YVr-0lTo;
	Sun, 06 Dec 2026 12:07:17 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaB1O-00000003YVR-1arr
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 12:07:15 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALOhT2659083
	for <linux-arm-kernel@lists.infradead.org>; Sun, 6 Dec 2026 12:07:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LimEewxLzl/6VMu9Lhd3Ml2f
	rclGIkvCB5zsvZGbnR4=; b=Qj4Te35WD4Y+l3HbsbkYJs+yHNRrzLVZo6PkekHR
	MwT55CaBwVQKGSnlrtv+1i6gHAUQ/R9OzQnZoCAcMfRSwWGpXwobWq/vTNdKuapI
	wQK4GebIi36voq337H9BWgKo6ZWfaJ7/x23MLvOgj79ANBJ40XfPC2us0OeDztGD
	8DcGnzMHKpbQ3qu+ftyFQHthk87q+h++P1R+7pWUeJOZAV4ozPakeLDCukHQZ65x
	sfQUaPyo+lYN3O/dvt5haVAnY5KMDzMV2THdTwi9JpFR6loacQH5jNW/woe5FclU
	LccBNhNQZcJD5Ke/acTSSEqSRzD2eFsLgAMSZYczPW/QiA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshkeat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 12:07:12 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921db6a9009so40878096d6.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 04:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558832; x=1797163632; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LimEewxLzl/6VMu9Lhd3Ml2frclGIkvCB5zsvZGbnR4=;
        b=YCU0cJHSxAzgKkG57yJ8qAVx6WfGgzacmk16oH9dtB32YOtI28OLl74G9dmgPpcJzK
         7U/qnHMefR9/GRbs2TQ1XXUWk4hbYE7wnTL6TOQoMeD+iU8DvpgnNukc4zVAefnozwAX
         jC569P5d2tVe7rlH+89uANjlV/xr7BY5a/SqdaHxVN0TZinwKiMP6iscA6wUfqasuw98
         6BAof1zX0YrM0Bgd8PiLCGWWOm1dVZNXopHj58tTfljsofGfZ1RuUa2fAuI1nxRUQQju
         KhohCeafWwCoFJzcJQkvUABdPKa9R1Jwjvg9Zy3QHUGOgV6d91OvbVX0Q/h4FBH4H7EE
         XWew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558832; x=1797163632;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LimEewxLzl/6VMu9Lhd3Ml2frclGIkvCB5zsvZGbnR4=;
        b=TyBiUtP3Wh0aF3ry1i3LnhtAJ+YRehAK+TDSjW78kewh+2I7j9GoRr8cf075Xhr2tZ
         mcIUN+v6pxB9ChSuBfSbVcJTbR0GisX2WNuVyTKanPURBOe7wH3Ov5PonC5PhzQJL+7q
         wHYxCc+v75DNPYdPIf+EUdMvtlvfKHouuJJRbeWq7zgZBX08dC6NzUiB4Xz587MRXcMQ
         X/ClBkW+LLoJGBq2Ingbk7EzuRgmyqp4ZJZqh3Uhj6qlcFEcItK8cY7QHD3MI9kUWKcp
         ObFl8IcmfsP/Z4WusAo8LjDI0b20Y/mWSBOgMDKZ/Sce+A6Z+zGK2+CH+YuwqrhmxQXu
         faAA==
X-Forwarded-Encrypted: i=1; AL+hErFhdbAFv5ObBTVxQP7MJZrRlYO9yB9H4bRQBAmw5xedzhhVZ0ZdOdofYrUYTYPxfVNxqS3EXVXwHMjx3xCosToE@lists.infradead.org
X-Gm-Message-State: APuU4Z++5Z/5vDenzWXDSbcHtm3gIMqLw6V21Bu8qBmM6/Fhvf6ZHQXN
	NvOc8KN0epWuV7dU92MiRL+KBcah5T4ISR6BHZTGVQdQl5h2+aKY4G8/hnT/DiNc5JSUsmp0arG
	oL4advY/9zKAjCt1bFo0HjPk2pzH+5TDg+gQ5E3oRjGZsHfXFWc9BlXbkHKR8ge2jlY9IJGIFHJ
	kovA==
X-Gm-Gg: AZFdTZfssRr/cV3O/B/Do9AvfTDnaovkR2tRBPo6BiUN2hOz79A7kIyUGKZA4oXKLcT
	f9cuX5gHdEHhfhbHcO77qlIfc8S4envZc4aM8KRQhMcr7ioO88GJxjJHK9xkVeF+R8Ey+emdVyK
	TovCV65/65Yo8tpGBYV7iod7+wUrgNbG0/zQp6aI9SprF3j3Qg+3GUAuJPBJbVXiBA1tinKsvpw
	9yQ0Mr6ua2UsdU8yoSPJ++kf78L5SovgR6oh2JcjJd7yAKRnPUddvPch62yUVT9f6+YbfZsvFqq
	Z7qdS3wAHl4saNfHZxIc90bDKlR1G84oZ5XwJY8t01BD1tYAQKi87U4jL0+HOojMjHD5x7J1rZQ
	0hVriPa56PMQvavuyeDDm7kDyA/uk3WeVcKaLy/lFGjOOQM4DzSASIMh7r7QIoA==
X-Received: by 2002:a05:620a:1a10:b0:949:3ec9:9d6 with SMTP id af79cd13be357-94a82dd93cbmr1174865885a.43.1796558831418;
        Sun, 06 Dec 2026 04:07:11 -0800 (PST)
X-Received: by 2002:a05:620a:1a10:b0:949:3ec9:9d6 with SMTP id af79cd13be357-94a82dd93cbmr1174862985a.43.1796558830902;
        Sun, 06 Dec 2026 04:07:10 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1679cc8sm92762015e9.0.2026.12.06.04.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:07:09 -0800 (PST)
Date: Sun, 6 Dec 2026 13:07:09 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: keep RXC running for atomic filter
 updates
Message-ID: <axVP7a_l0kHA3ASk@lore-desk>
References: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
 <ab898725-46fb-4793-82b5-8a9aba269910@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="MdfTR0cQXIqb+ULr"
Content-Disposition: inline
In-Reply-To: <ab898725-46fb-4793-82b5-8a9aba269910@bootlin.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfXzgcOrHcg5Wyi
 Ozr17nCFsKza67M/iuMICFHYq0fSlw0boFiMONfLIKsr+ZEg7Ry3HMPYXmwB+4+0KKfOQEPKTxS
 vcPWbC/2oY2GMpxy8ONUX7GfWD7sVF0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfXzFbrQvlBJogl
 lH6oA5kMUiTZWPT4i30Jz8Vq2tDUeTIQZktbdyoJDmRMyO1yZHsiZx84ppWW3MCGgA6O5K9ELnM
 C/BKJCdnoVLapsj+RfqZRywUXIp+Wan9I4NmUz31O9ukTCO3VXKmD3eJ/yDUaBqgFWE5rlim3Mf
 BSrhm0Xi3qtfTIqNC1E2P4QdEomjF+zFrk5f6Wziw0SpWDTdZQgphdZjq+Ra0y92VadA/0PaAWO
 iBAQm/+a2jhrnmPENHAlTcgg7EVrzO0xsi/Gqn8kmXvCmP8yhvk6GqjQIs+bcxXwKXaopy2rADH
 76VVD/M+vuR6d7w6R86yGiL1DBKSGp2sAoAuPOcgyv0eG18okRs7ftf87f+RurNWs1yfLmGPs71
 iCagigjyBFAF4B8uo0PWgXT9eLPiKx/l/pVydE/TwuWyRKSNw0+PmiYwa+635H/y+N6nMYgUOuU
 L3DiHL4PQgmacASZFlA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b154ff0 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=NEAV23lmAAAA:8
 a=WZhvhkGb_tGRX5Gvt2EA:9 a=CjuIK1q_8ugA:10 a=WjxvRvYk3ZeoD6JKwfkA:9
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: cs5JuArl2_HyMV3mF9VWp0P1A4fHM45b
X-Proofpoint-GUID: cs5JuArl2_HyMV3mF9VWp0P1A4fHM45b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_040714_428110_29372304 
X-CRM114-Status: GOOD (  26.78  )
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--MdfTR0cQXIqb+ULr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi,
>=20
> On 12/5/26 18:31, Lorenzo Bianconi wrote:
> > stmmac_phylink_setup() allows the PHY to stop the RX clock in LPI
> > whenever the platform does not need RXC in LPI and no VLAN features are
> > advertised. The VLAN feature check was only a proxy for "the driver may
> > program RXC-dependent registers from atomic context":
> > stmmac_set_rx_mode() and the VLAN filter callbacks run with bottom
> > halves disabled and cannot use phylink_rx_clk_stop_block().
> >=20
> > That proxy is fragile because it changes with the advertised offload
> > set, and it does not cover CONFIG_VLAN_8021Q=3Dn. A filter update while=
 the
> > link is in LPI with RXC stopped can be lost, leaving the hardware filter
> > out of sync with the software address lists.
> >=20
> > Since the driver cannot know whether a filter update will happen while
> > RXC is stopped, keep RXC running and never let the PHY stop it during
> > LPI. A platform that has verified its filter programming does not need
> > RXC can restore the power saving in a follow-up with an explicit opt-in.
> >=20
> > STMMAC_FLAG_RX_CLK_RUNS_IN_LPI is now redundant, so remove it and its
> > qcs404 setting; keeping RXC running everywhere supersedes it.
>=20
> That would introduce some power consumption impacts though no ?

Yes, you are right. I guess this is a trade-off between correctness and
simplicity of the fix.
If we disable CONFIG_VLAN_8021Q (CONFIG_VLAN_8021Q=3Dn) there are multiple =
spots
(not just ndo_set_rx_mode_async()) where we can access sensible DMA/MAC regs
while the RXC clock is gated.
I drafted a possible fix in [0] but as you can see it is much more complex =
:)

Regards,
Lorenzo

[0] https://github.com/LorenzoBianconi/net-next/commit/87da83ada7e971e78908=
ccbd5bbe104b00654124

>=20
> Besides that, we have an async version of the .set_rx_mode() NDO
> now: ndo_set_rx_mode_async()
>=20
> Maybe the right move is to switch to that ?
>=20
> Maxime
>=20

--MdfTR0cQXIqb+ULr
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxVP7QAKCRA6cBh0uS2t
rM6HAP4vEUylKW+GxS8IVPVtnvo8ifJGlFckeyiKcEy6UKltGgEAh4oUZJBQWo+t
J3nvARr7HXe5TdRETyIQK9NLHTFG4wA=
=lwDS
-----END PGP SIGNATURE-----

--MdfTR0cQXIqb+ULr--

