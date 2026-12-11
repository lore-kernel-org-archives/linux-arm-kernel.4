Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2341606A697
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r8h77d/i;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ha1m81e0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUJnGNv0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=; b=r8h77d/iPW4Kzg
	4CML89pmKSE00vX7H9cJR943Pydd6TRIiP2NyWNgig+LYLgjIoGLDGodoSX2zxD+/Jq+gsfi0Ts7B
	jLTeGcU+xSStxAMiXl6nMBuW2jIIdf+IfK55MAbXjyyLbT+9NUomM8db+hJ/i56aXtWvZW5icpkh+
	x/MePMKf3WxUoQQ9YB4eoxJY+CuBOZypN2I1WKUkcoSbKt9+gQwZ+uQO3k4Ro81XQtut2O+sR4DZO
	QJfj75bKZ97qErtghIBioQfPPwi5dwgrsvgRt9lSzv4eo2+5YpV94mXIjg4MYsfNImTWcAbK5KaW1
	PpjbqOnlsInWeJzhYjBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwCA-000000005kh-16pY;
	Fri, 11 Dec 2026 08:41:38 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwC7-000000005kB-3iFv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:41:36 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uLsw1486631
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:41:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=; b=Ha1m81e0Eaz/6piu
	CM0kyjNOJPHEhsC0KDvAMQcfAIv943sfuUbaMsznc86rh00xNDhneQdlr5dBHkDY
	dPoIkM012O86z23z9bR1OqYQmvPJ9E/8YPbu2EAMQWUirwnOqxavHmnLBW8Twz6i
	wJGuRcMVDzJfvxfoLFSK8cG8DRQCXAzA8g7UCHS8ve6JDyr0KpHxMRPgbH8O61+T
	4XDYwdFaNSyCiObTvRwi/djebmez96f6++HWOmAzAqKvTjxVnrJAp6TEfuhk/Re0
	daJZAOypqilQp8f+9uS8HBNdzQPpXoEHyr0antGfjOFMxtxI1GLbDr5i2E0eWcFB
	9FUgPA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1tgts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:41:35 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0bf2140b7so6891507b3.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:41:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978494; cv=none;
        d=google.com; s=arc-20260327;
        b=kuRx7cdb/NT2qmE7wageFLGAL+hGRuFycc4As/E2n0Ciw4rMB71ymIseyyR5hCll4y
         XwP3kzXhvloTlwM6nVpixXiVZkDD1PHB+IY8mY2ME8DfFRoFzZrK34uc0cQeA/NpPXqs
         rgBamRaLKlROSkcPnR2ksQesCPWkrVp/HOgwxyI/t9a43aJcBaQXiAjf8jjv/mfHWlmR
         UfX11IL8JrSQSlaCo7+gE0v10/dmBqAUIUFlmXsBmRBT2VPdeDU8llcABsq5+MpDYefp
         PB8YA+wu2obK4rv+1nxYra9pTYd6j6oXjShgwKhgn0c3YYVzooYibRn97Uos+Rivw8ms
         YacQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
        fh=Ucbk7Xq1025h/2LVARb2vxr4t0a0iDSa1RCzPn/UM3U=;
        b=sqXXfRkRlnEdMWdjPmH18QraOvOMDDgeoJdkUN2UEBWoGWa+vnSWi2Esrhvq4Qix+E
         cJqXjSGb6V+69VqqWgXsNkyBOj/UlMEDr5DEJeSg5t6CvkEoltKmgLqgVCOBrhCWjHx8
         aZtXff/K9087ZeXJ8n08lZkT9eFn6WdxqQYThqV/GzCqnm77N3ivM/2qwRgUki3Aji8s
         GI5AuOmZm6J5QjEvYVvCm5PXQx3FqyyoBEQbNKw3m7I8hpzxO+O8cWRmV8Dqe/zWNmEV
         kCucjjVC/re8YwnithfSWV+W7Lt+MF1o5n/v+1hC1OGM6xryGZrL6VV+Ss/D5tJt/nJw
         bkoQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796978494; x=1797583294; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
        b=XUJnGNv0Aur/Fm6vdhEIi0sSTwuPFdCrmihIQbIWPrTSbeqtEt8c1RZqJQb12HnKq9
         bepFcaCdlfE3gChthlvHvBFwm+YPmTkEv88HAmcMWGZJZJaRg34AAu3qhyCWU/jlalAB
         HXLsNOLjjcJ4exIjD+hRZ+qNcrWJBLqW5f9yhXeRp2ydwX+o3RI+nRenyuRac7dde7Xz
         EzgRpra2I/Myj0bS8dMYN6XjqOngcrlkQwDpc5lOfmAOvd2C+3ymAmFHnMg9XUtWqCWK
         zYmcN7fmcNMO2pW50sEA6jyNvnm7pO6iEhigxoMv4YLgZdDXjwViCQuIF7/tvF5zykTb
         jvaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978494; x=1797583294;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
        b=OopRStbBAWJfDKRcZJ5RDYNPoAb53DFIxWHwVImujELtqYjR8JmzUxwzVbobI3csz4
         hAXlk4hrbeHS13XTK9LGUyq/W2qkd4nJv6hgNQGqH03VJbTu6KTdy7SaQCIrtG1hAK5E
         fPe4SOmmAVIs5H/78OpI7yraFqkPuipE7wyLXjp3FU8cSBCJMZpsf04j7KaD3xdRBwHS
         8dnnJ/R5i+PDfv4fPBj5rTiUNMPR7Y2ncpFWfbB7R7XZjbqUbnQJTS+wQo0wLn3RT67J
         ccqF0/Ez48TzO5IJHJzBZmL7ay40/nRKJC7L2NV4Bir6Tyy4U8dc4w4cbYEdLOZlFGhp
         dA1g==
X-Forwarded-Encrypted: i=1; AL+hErEkUZd+kfWFA1fGcAUQrSMTZYiMq0xzlIqGNb8XDU++oCjAqopMh5VTw8ihYnbpX6kmlHzREdJQDFBpUbj08DVO@lists.infradead.org
X-Gm-Message-State: APuU4Z8Afg5CRNsW9LlcWsRhiLPiEYVUDSlMifjk1fW7ay7EaDH36I5X
	rChopoJzXdjAf0ghIqk4tTsJqJoxJjB9uI/m3Xg9eDAXOkiNDdt0OFeEcf1SJ7VNZ7wyAQtgm0z
	L6bV1Oc2/C4v1Zf2oV6VuQNRipj8NwbeSNBbq71UhxK9NVpLjEVvhhEkbqoZxNOZsPrwqWM8OPf
	blXnKRF6PpSSUBIjRTMGo4KOs4zS4gcnY93yHAziP6hQWtd1rp8iG3
X-Gm-Gg: AZFdTZekUuS3CUyUUMmw1YLrGZQrwqAOIbfmlCeff/k1S4KMVozN/fyMwdeAh+KJMkM
	Mn+1jxKW7Qy2Ce2iOaR3AyTmxLfbDFCVyoLav15/myZcsqT9NTYiWOWxsp/9f18Tc/KVqS1gvYS
	ufatbSt5g/NaXyMn+lEqjJVJBoKofzPMiprP8vdOPpf9j4qrwOL4mYLr1juQ==
X-Received: by 2002:a05:690e:130e:b0:66d:1877:121b with SMTP id 956f58d0204a3-680500aa1a8mr1715160d50.32.1796978493981;
        Fri, 11 Dec 2026 00:41:33 -0800 (PST)
X-Received: by 2002:a05:690e:130e:b0:66d:1877:121b with SMTP id
 956f58d0204a3-680500aa1a8mr1715130d50.32.1796978493560; Fri, 11 Dec 2026
 00:41:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com> <179697770123.3307.10182967903138075081@kernel.org>
In-Reply-To: <179697770123.3307.10182967903138075081@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:41:21 +0800
X-Gm-Features: Aa3M54qBWefj3LX4HJLu_NRW9a4SrATDj1SR1_DhMJOZ93yxeit_XtN8mWCXWiQ
Message-ID: <CAPTcHHSQYNhu8Jgku4_qT+8A16udvx1dQLxiw-GQs+hsETGPGQ@mail.gmail.com>
Subject: Re: [PATCH net v3 0/2] net: stmmac: Fix regressions from dedicated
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
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX0TANFH68S3AC
 nBylfowXY34dZ2w8mc9cAQWAWt6/wS4nOY7GIjY2R0UYUaBF69x44kJwNblpiamjzvEhRuxL159
 l8Y6Unia/bbCOjNYN3kntfy8AE4igSHzr/DA72iLZOqUEidqfHssr2Am1nCzo8oZw8TqIR84XIP
 gbyVEB5iC7WDB8Cp3ViK7ieuf/rlQN+o/8AfK/xA7JTeELTLlIF2+/eUii8tjeemkwpd3ZBc4iW
 R2K+6QmbqBYPY09Xsz+u8xugAeFr8MR7JpOA9LJWfTU4uYbIQNqgaDylrFeJJloUIhPc6WHKblh
 fjArl1x2MlXGza1AgJp/HBradBNpwHJHF0kWfNJ7EGZyXfyRWxitKp4ckKyxD9hcRtuKTQv5FUy
 LPDssrpI784y+Sx8p47FJa9pZYEcfQXJ+3l1g9VwF3BJWbhB0QoPUSIJzqU7BUMED9ULyH0ptZ/
 24O6l0zHIwEGaLRWsAQ==
X-Proofpoint-GUID: hgoykmjBpBPncrgHoWP3msaRiw0Dn_5i
X-Proofpoint-ORIG-GUID: hgoykmjBpBPncrgHoWP3msaRiw0Dn_5i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX0GUQqBulYaCh
 76W3AFZTzacS7UVmKJIsJgYzZd7Gw62eszk6AP9oKG1LxbGDrQAjKsfWanEVYlTFGMldcrJQvhP
 PyU7q1HtzvN5OtKAMlDOwOjeJlliAL8=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bb73f cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=lbjSeJNqdIihyryeQPYA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_004135_931329_F7144A2E 
X-CRM114-Status: GOOD (  20.85  )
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

On Fri, Dec 11, 2026 at 4:28=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
   Hardware: Qualcomm Nord 8797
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

