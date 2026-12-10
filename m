Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27101606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QMD14Xzd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mc6Welzb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCW8CsRj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=; b=QMD14Xzd59JFHd
	ec8Rh4C43PtUNbfrAjU4IX2R9X7Sd3QAVXtNQtsHfJpCLGnPCLFXoNO4j4HP06t2bD66WnEU+ukeR
	o+wghISp88dPu9Jgx6ri4VfSzYxkgTReCR/yu8V20XRFuzOnEAVfsGY1JIgCQJ1CmpFOHBL1qWltH
	2JSDYIxwWkhxDqlC2pfbQEJuWibZxPpro7ENeSJwaWPm9puutJhSzgcyL+be01bvQv8QCoSoVzfCU
	fZgQ5Gl/Fe2mB8SRYjETigCsWp7Jyzecd17QzoIi36Id9HbQu2zTi6/4zqqoUJ+EIeZDt4kPf/kHZ
	S1hAj83hrOhqG9BgPpYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbV15-0000000Douj-3jpY;
	Thu, 10 Dec 2026 03:40:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbV12-0000000DouM-2vVp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:40:22 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3XagS3562564
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:40:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=; b=mc6Welzba5jnEQwa
	m2SZbnzqHfdjkTM6lXG2jEipw/vs6fUNyEHR3kLncgQ//Mtngz6z39jmRo5rORlQ
	Sns4Kz2Pyfkaf8qTerOjkz6TAcfa2IW8Uh3w93qSZwakH155W9xdew1euf+CYkaG
	TjquxQUu00SH2VO54tQ4s/Yo78VStkVyHykDSI4iEMTX5yltdonXK8dY6i4xKneu
	h1z3EC8FMV4OxrLboUDZ6yTMj+PsFIGICM/Gnov2SYon84upOyjLSNIO2UEe81Fg
	9UiQCLcisZxTx9I5qu1yB2qK4+cArDEh/sQnAORR8TUJgo8U7KPR8sYQ6LS4fDqj
	RYGGRQ==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpsf6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:40:20 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6804505ebe2so16801d50.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:40:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796874019; cv=none;
        d=google.com; s=arc-20260327;
        b=n1CkQt3y1AQgv7JwddK5g0tf8DWZ30GfqV8I8/rr/pCeCOPUrjLFes6+Qybeax7HCP
         athTyprSMIZmKySY11VXusGZ9JdO2eL6apSJTqROysrIN+e3rggsKLxhpfny2zVNIZ0w
         nQwCIYa32MeG+bYeLFcnOcM6/fsof33H/xhGxmBSEUgJBQedkVdR6s38br7GTm5o06lD
         ytvV8nUQRf8Rx9PTvzYyUu2GLrpTbgWmzA+uya46o3GY+2vwIIhLQYHWlIIAR4WevI6i
         lbuoo9xq2gfUf4Cz1bGyOPKI1AkPiJLFQfSTO2qNCyKcO/BwWdHqiql8Cr5k8pOKzpd2
         8TAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        fh=0oEW5L/IhWmDIagR2Ov3fRWKTtthOgvYJaw/2zzBXJA=;
        b=Py0ypq6bhCF6HJKNeDcqNtWEEUIM9UB782TMUxyfItFLSABz+sSfKJC+zto6eBHpvo
         KPFLV8fewjEXueVXf76766ZOjxks/LSCsF8GZgvQz6sLTUMFqBRBjO1OAHBKZiYnnvkC
         ie9eAU3waXQYnj2oiS40EuiwQKgQHcecYPE+0daEWx6HuGdrquewc5Pf+SkGaIjQCPUy
         LM7dPztcXfJADK98Ei+YiFD/RoVBig9sq8UtWottrCJVieL4W6sAclHeuwF9+8H3+e3W
         eNG0dNqznk5AewlFREUWErrK5jSHB87UD+JvcfHsfghYUIW0AsVsPmbVpAQwi2GirKdq
         9c2Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874019; x=1797478819; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        b=UCW8CsRjON1JRqj6UtKxtFdyCBDZAKbyDW6+6gYdZ5DtnfyHpl/pTjdX6hXDs38ZDS
         eaOTKFRIvzL9Lr7zsG1FREEgpl+pqVr0MC9/sJAHSxUJggqTuDUwG6zjgwvDOVCYRUsZ
         +rg5kuTbU1l66DufYkaEaw5ENqTM7uoBNqmzdczquDEtARH+MlUduM+KmzGZgUoRCDMP
         v9khcA1E/SMUhEoR8iPng1UN7r7s8+QOKpgoGiaSbEqlVf/UPEG3T1GLIhCs9/D8Vi9Q
         HvHz43pGo2Qq8h4TlkR67ZleNrGt3ZQHgZW9O/fDYkZCZTDdWk8hhA5uydSyzVR/mi5o
         Ufog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874019; x=1797478819;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        b=1glF2GsGfq+qpdKE8B/h6dJnDDTFdIcQlZ0NXLvd+GhhIu40z1qGLdXqaj3BE/bAyS
         99sJEElpl9MDAlh1Cx3Jp61lrB4YIvF4/TrlzBplMDa81/oeYVAa4IoD2SnbCKT1rX7O
         3WXJ5mySYAiPi2VLxS0ZKL86PO62TXe9YwUYmNP1/rJKl6qM83b6Oo1hgQS4erdGtGHk
         n2dPpmdEBrUPPwDbZbzEykA0veDaxrZV1wB4369xdyXAfkmqGtaupvQF1FiykiBZqYwn
         I9DMLXKvzW03N1EHLK8aoZJbKKAFZhC2NZ7xqwy1aDy++cSIl+SIGl6pOo4W7V5ndxYp
         kLxg==
X-Forwarded-Encrypted: i=1; AL+hErEoEtPu9YxgkiizKpd2/9J/i/FLfNbFSFuchM6ToONriOpnhmoEO1BC10AV9PJP17Pl/4gqLOWlUIzTMektPnVq@lists.infradead.org
X-Gm-Message-State: APuU4Z/jvCiJvzYMqBtkudAzB7hyYYGoOQY1FYrUo6OcLw7UWZDsPBzX
	7Y8UV52TgqLVDC7MIAnZy/G2sNHttBW5GNrIqto+fCFgHCg9ztkvlYi33vDgepm1JJyyVDOv0wg
	SZpk8AqBWMPWYRTl5xaaHJFu0Y+IUwpwBxz1uy8Km1LqqD9B/FXRJlz8H9csZ2q8qVV1kVCr0/v
	6Z09xdtvWUztk6e4N/7+ufEHE22EJae2nL5FfApSKSnli0I2Fbx0pp
X-Gm-Gg: AZFdTZeXGDOZolSPjDOK7iti0R2ic/Gfu838NckjY2w1AmWtyTCFJc7XUiqpJ4c3ZdX
	C6TAd0x/kqdX3+zxEwBTmMFAas9/vkSKlYRO6VqH7p80Elg0Crp1CMDqXVY8R2yMOl6iuHsPlaX
	lUWE6kuOqWZJATyp8Bad3JMq5mLk9DECbw6QYR6GCVbW+qsgbe5YeLJ83p4w==
X-Received: by 2002:a05:690e:400e:b0:67d:b155:883d with SMTP id 956f58d0204a3-6803cbcdb8cmr788910d50.16.1796874019088;
        Wed, 09 Dec 2026 19:40:19 -0800 (PST)
X-Received: by 2002:a05:690e:400e:b0:67d:b155:883d with SMTP id
 956f58d0204a3-6803cbcdb8cmr788902d50.16.1796874018728; Wed, 09 Dec 2026
 19:40:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com> <179682044002.3307.1803714194895910268@kernel.org>
In-Reply-To: <179682044002.3307.1803714194895910268@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:40:07 +0800
X-Gm-Features: Aa3M54po6J1xjKtDHal5a_9xWw27t_vyjjnkYZPtiJrOi-4m3D_hDGY_SQRWX4k
Message-ID: <CAPTcHHR7HD6MtxYezKkM4ck5P=yOiobezYPi-ppxkDODEA74-w@mail.gmail.com>
Subject: Re: [PATCH net v2 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
To: netdev-bot+sinfo@kernel.org
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfXz36zXLkqcW5A
 VdD0CUWQB/DPx5tJC6Pqeb6bOTupVpa4Ro/y8+nLTno7JQyEsn1N8iP6AzZ1S6pNnNOYb9NFxR+
 jWMsQgx4N9xfItTFap1s1eDYAPT1O1M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfX9jyXwNyT1BCy
 pm+xsVe4Ke/QKWt8ndYXmHAFlR2glPYJDDoStssehoxYAHoxOd0hV8MCGQezTrs9Ikz3GBWTi8R
 HPBscYXG8MxKREEa9ZM2GuXahjdaD7E9tNpKc273IlQtdsuFD76+qmmc+/KVFrt+5qieiS6mOGS
 wl5GieHv1H3GbWbE7i0pJKVLRtWr08//n7lpmSmiOv0R93n2QCroF3oWe5Qt6qotVRAVLrw6U2d
 8Vs4ZkjQuXznLyPOp5eQlLbn1tesWM0LXy4R7PdqXmUWUdmAsAE/khsoKq006SMp19xkvBA1Usg
 Tx8gfPtAi78KLhvXt9VsT6ZDdhKZBizUEvfnDWn1+u566/x1LhhWgMPJRAzqykkKYOAfICx66Yd
 2FdKsVbp7VG7JktYXuWGntarikHyXDygA7Uu5HnUzV05JBeYWaC376oxKeozbgBPV/6iKZCij97
 +XZrB1w32XJ5IjyR89Q==
X-Proofpoint-ORIG-GUID: BMKdwrtPHRkRNnVtU-Yn8j_y1B1GMzNr
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a1f24 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=lbjSeJNqdIihyryeQPYA:9
 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-GUID: BMKdwrtPHRkRNnVtU-Yn8j_y1B1GMzNr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_194021_143051_FC1B61AE 
X-CRM114-Status: GOOD (  22.12  )
X-Spam-Score: -1.5 (-)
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

On Wed, Dec 9, 2026 at 8:47=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
The DMA reset issue:
   Hardware: Lemans 8255, Monaco 7255.
   Reproduce step: Mannually trigger fusa error:
     devmem2  0x23040CE4  w  0x1
     devmem2 0x23040CE0 w   0x81
The safety irq storm issue:
   Hardware: Nord 8797
   Reproduce step: Loop reboot device 1000 times, device crash (caused
by safety irq storm) during boot randomly happened.

Best Regards,
Hongmei Xu

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

