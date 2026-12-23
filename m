Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9ABF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 15:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fi5CnyAA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1DWOMU1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CKUZqKeZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nQQ3Emi2VBMaEBtxqYH8rErGnPGftzp/H06re5nMlqY=; b=fi5CnyAAQmjpYMHFrcgrcJGLyL
	I3FuiZ9SYytXzoAbHkM9Vj2+9/D4uaahiWwsoRE6UmKKhRBwMHJ9HsdY6crCKtdCn0o5n1dB902Ut
	g1378nUjNTsLaXLw547oaSXT9McHhmXPKjpcPuj92fVv79HGtvhfm63wRUNkF/RMp/bUMyIkCedfH
	J0PpVrl3jIivS0d9t4/AFRNhj1pm160EOsNwLsz6QZ7IWo+wrT1aVgg3qAARQclvtweB8gQlzNKjq
	dVPIu/n1omamMM3jYnH5NpVdQ50zZSHXc2/JBJ/cg82/zUQ4iZWks4VeDI2T19j2tKbtibBhfQ4Q5
	UwaVmuCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOkV-0000000DkrP-2bxG;
	Wed, 23 Dec 2026 15:59:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOkS-0000000Dkr4-0zZp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 15:59:29 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpb604119689
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 15:59:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nQQ3Emi2VBMaEBtxqYH8rErG
	nPGftzp/H06re5nMlqY=; b=m1DWOMU19TNJgLFCvGivCL+EINkFBtUSrhdAs90v
	vbLPAtaXp773sLR9EbvE6jmm5qJ60wm0vZ2nQ88w026lwXim3rQBo9Zmmxg4j3i7
	nSMOpkTcGjWv6SwVRFT9LeJeC3OTkVONJM3nJ4TT0AtooU2D2o4boFRIjzGZZLDA
	f5RzuDlQ/v25rVG2HAww00/emnESgteTxS5wrqdiaYGvLaOl2XHrT6y5RbqBq5ew
	9cVTpqWB9w3w6QMcBI28Rzas68XYGTFRvZ3gSCu4i4/5OYupZDmyQP8bWb/yGgNh
	pGHN1pKogsXan4vqkZqbOSI23qkLrFGkK0tdJV90X+0dEw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3ysdhg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 15:59:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95452706a02so420431585a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 07:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798041567; x=1798646367; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nQQ3Emi2VBMaEBtxqYH8rErGnPGftzp/H06re5nMlqY=;
        b=CKUZqKeZ94MDQEfePu/33HQX1InvLeFoURWBS1WqLW104mZM9ClPwtBZGhjvA4Lg9C
         ZHJ781I0LPEvA1yaMD5OmNuBJM0UqpKpkzN0WcZMk9EQQGgrYduXBh4bCgmAbizF3mni
         bwk73v4qqxgKHtdzbAivzDsO0lfbojs2sZ9XV1vz5S0pwES+TaxuRvq7NX8WzzE1mB3m
         YoXutqyEdGR7r7jWQEUiZRpmlOElqoGaAx1G9VC5pBDJ5koSZ3htiG3pdfaDazPUnqa4
         RFVbtQlvGIN9egjTBrNZD0a2BgbVZD5sYFgZN9BcZIx+/7zzgAKEmTsbfo3hKPVtp4Zo
         aPdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041567; x=1798646367;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nQQ3Emi2VBMaEBtxqYH8rErGnPGftzp/H06re5nMlqY=;
        b=N0pCEpE3wXsV3D5QADMBKwNQoqguIrR+MvTwVKgEPoIlYoDcEYzRcaeJfL5ctgEIq6
         o+4d0m9TCkKt2zVo3taHstBNdRxE9lf3r+U/umoUq6KwsYw63VE+2uRDGtudAwPljj1C
         HPDCDKOKnwFb1NLkub3jNUkXtu2JVQqmj5w+j8FQ+ulEoKrXqsKV1BLbmht6nu3gvypN
         p9rdcYx+vhKXYs24cFzgW87st96tCUGpjub+egDGbG4z3hkjDMcJr0K0roj3bAczjGz7
         gtkPRY8GjorwCNMEuHR88Edmva8jXdopRXzdrrVdeBjsb1xUtMQ3HvuABAj7Ytih1aSQ
         LzUQ==
X-Forwarded-Encrypted: i=1; AL+hErGfvfuORzgRjsjKiYCxb9msvlw7l2vBm4W7HeMjIW6izcnpFkrSYmClBda+ECdsxnxm0ZgEKVyAh5JDojJ1u/1l@lists.infradead.org
X-Gm-Message-State: AB4q+uGFibIzLNzX2Et6TpuzlVIZoM2ujjjzip8WrHx4WMiV7fIq0d8a
	Wr6wbAoUjHlaBMLaDjJFpSMrX6ls22xzT9wSp0Vypi1WCPCW+Rk/pbpq8OUhjyecYLIOfLSqRbK
	q/q0BPDes9CiMwj+tmYK0DQj2C/HS2R8m5Dy8CBLMuQ5zPz8dEy9BDiznAwBHGzidHXCN8fQJOL
	RnWiXzm6k49g==
X-Gm-Gg: AZFdTZfY96M4WCIv1GIG76rYC0dmBvOXsfJLDVzLzqs43AaTMUU9Bn0atF3xICguRa4
	fWKxN3/dSW4XYbTJb2HsqzWV5Q/8PhoEq89clYxHHa/128oaZcjqVaON/RTz/u4OSr6Zpcy3WUG
	cbYOEeU/OskVz5t92DmrQGx2qzdodjLXt6voMiwGIip5mNoSMcUjjzYqtz90xQZb9ME1pzwHg4Y
	ec+xR5EZBIeqyCfIzd/rcdMpwVg1xtME65vkH3wCV9M/GhyEK+qtkqnhbYRp61+Kv+k2j/2ZbCv
	RFvLEwdArCO6e2l7OXxK//DqT8wy7PGY2+pob5AtEbQRzurRc7gsdCIACfbKOGJkzXET+GN9mXn
	d3H+NxImWERTsm0MFL47fx+E6fQCUMbRReBQQU9rwBDu2IMjLdiLmhlEI6Nyd5JfVE5aRMto1xN
	Y=
X-Received: by 2002:a05:620a:4589:b0:955:b4f3:4b3 with SMTP id af79cd13be357-9562c9bc244mr1092869785a.50.1798041566523;
        Wed, 23 Dec 2026 07:59:26 -0800 (PST)
X-Received: by 2002:a05:620a:4589:b0:955:b4f3:4b3 with SMTP id af79cd13be357-9562c9bc244mr1092863285a.50.1798041565992;
        Wed, 23 Dec 2026 07:59:25 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm255971115e9.1.2026.12.23.07.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:59:25 -0800 (PST)
Date: Wed, 23 Dec 2026 16:59:24 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Chen-Yu Tsai <wens@kernel.org>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v4] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
Message-ID: <ayvv3BS5IHt0xQ9w@lore-desk>
References: <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
 <179803124857.3287.1220194533431381083@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="P7r5fw6Cy+RtWIWW"
Content-Disposition: inline
In-Reply-To: <179803124857.3287.1220194533431381083@kernel.org>
X-Proofpoint-GUID: LVEet_5-Vr9lqak-40HIZvpM9h5XldAs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MSBTYWx0ZWRfX2msHfbn397QC
 p4b3yvv/0zp8sBsh19OPek+TB+zKbxnTleafR/z8qOiy4x1XZB8obT1OflIrWXik5laYj7KTebJ
 m6wvoqEG7tBQFd6z67cmi2YeKd06CHR68uqeaxbT5k6wDmj9XQQ3ubUAKEOUggYciuhduvKB3R6
 Vafhbhjduvx312tu7z/SR00bYTTA4sEqTlgpyX+yYJmqhGSXlkAf9X8b6bMlxAOivPVbx1ckMfF
 hwfoRgXTuSHrgdBVsTsiCf7JXfF9AAc/H1I40EyrYpdXN/pWQ1E1YL6zchhr15J9Dl0cHP4nPaZ
 XAfgneLdjcZ2fZ/VFj+N4RG2LjY6xg8J0qIM+F/oxxW9v0KY1O+MAXG4F5rrKkAtKTY8iNbCWSx
 3UVqs4kCz5MnMCBXJsC+FLAy4wZjpEVsSE+06kleSf5vk7aV0mUARyAmGlQxqEk4cfOD6W0TeuC
 CR6PVGwDLzWYmromxCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MSBTYWx0ZWRfX3G2VOhuGI8yO
 fWTuXNqy5aRuSiIBEFgNFuI6LonN8ENlQluoh1zz9hyfPGeX6PZYLZ3ud4PhVvyafIBsp/mERQF
 56VsNb10yRf8qkhpku1H3+1iN8z5d0M=
X-Proofpoint-ORIG-GUID: LVEet_5-Vr9lqak-40HIZvpM9h5XldAs
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2befdf cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=jeKYxtEjmYGD5WCmXysA:9 a=CjuIK1q_8ugA:10
 a=g_nqLY6ndgkNY4-M3IcA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_075928_304008_BA2B6CCF 
X-CRM114-Status: GOOD (  26.66  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--P7r5fw6Cy+RtWIWW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 23, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

This issue has been reported by sashiko in
https://lore.kernel.org/netdev/willemb.2f46da59961e7@google.com/

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a theoretical issue, I have not been able to reproduce it

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this patch on a Qualcomm rb3-gen2 board.

Regards,
Lorenzo

>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

--P7r5fw6Cy+RtWIWW
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayvv3AAKCRA6cBh0uS2t
rH2oAP9xhzl26vzchGsnur2jCp6xS/es3oFrPJ20/WLOPUPgRAD+MD/LtoKXXHpX
dsQmkZLdL2kYk208pY+LRECJslyPigQ=
=AyBN
-----END PGP SIGNATURE-----

--P7r5fw6Cy+RtWIWW--

