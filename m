Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CAE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g7s8apYI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mn+FcWZp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ynvtbs9M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=; b=g7s8apYIKdOMQA
	jSHguIPa0yKIrPLjLTnSpat65uwgBAPPwEiXDhDZ2Jq2KvAT4mbegoMQC8PKw3o8kMwL6ayi90rZf
	kuLFwJyrJZYU8XyepZ4rcQTIV6OjnqdpiCclnv9/Y1XS/F/ZRauF4TzrqG7s2R/8e4tXgm2ELpd8o
	tJ0ZsdzlOHuzsB/ymiMbF3J+pW0jpYsAvQGtfCKPxGbSg8lTIPgXdqmHmPQ3tm1nFrlLZayecH6NL
	PI4SL5xqKoUq5aSb4L/Nug5u83+RtwkQZm4zOVFuyi1hR1NyoiDmt8zQSHYSYgapdqNqmtSx+3BC+
	YKRl32kjvZdbjgVyo1mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYql-00000007Tkl-0Mjp;
	Mon, 21 Dec 2026 08:34:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYqi-00000007Tjb-2YsF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:34:29 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pDcP1846847
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=; b=mn+FcWZpKGG89Wne
	rLXfPRM+FiQDRlH/oQOdsi725kZ6c9UPv2neMDuZCqMfwiQ21IcwSxYKZQ8NiLi8
	av5BBlwZkXiVwOguX/uQh9yBpNGiN31yQiNklmDVCG8jBP3cSwwBhZVMfh1CJZYt
	G20xt6k7Ec6fx58q1s8CtY6olgKzGYOjiYXByF2DZD7lRPsQHQ/qlIeKZwRWVEpM
	M/14kKtPpo7cuhHJxTInNo67yaWYL7/6irh1NhzhaNp+ItBKBRr4COj4UDKWBrBI
	k1lrI6tUtrLNq9sI3rw+wip9yFIcVyseQaKDouXKaeCPcCiVXGxT6Ryfy9X0a8AJ
	gBlyDA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8cp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:34:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso487653185a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:34:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842066; cv=none;
        d=google.com; s=arc-20260327;
        b=c+Zk13DhVEteq6kKPp2bD2TEVXTqnk+1i8bm3CMhucTPU+Bylui3E79p6ZWMK5l/Zt
         tn4+OanZ8ZwfqxAC13OCHry4EGf7NOnVuxXO9BuhUop2ofAQux6IKSvZtgBPdRj4Vfdn
         pEUEl+QBP04RYUkn8X/RXFL6Y7mHn1MVxHwDCBeDSvv5/jmJcU5Ts9HnKJFwwHSfmeCQ
         q+qdSCpOQsIQHd3bYydOD7EGbSpujvqjsLLGRwBTMndVJLppFAS4oCEMT94KsQFBrvlg
         IY6m1l3lHQtDI/r2TQE+8I86TNfbnYLX1y87KyAMGTfQ+jzthR0stl8UFpaMslv+UPzP
         Q+Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        fh=SFmnpUkXnFeCMv0B6+wuub+a+ISC5lq5EKjPjYsNkqQ=;
        b=IL0493GwBk2UU2n+zSr8MNFkXqzZuNZ+zN4cxfcv0QxfOJoKGY+MyWM3DYk3n7mUUN
         5XDxdGD0wYooVYijhG/8kfuKkaK+HIpifpMZzOa2QrFHwlYOup08DXs/CxCI40PrTM++
         9yR6Z1nwITySXbSeQzgzJKti3F1SdF62hkc/DNpoqI7sLeH9saQI2CxFFO13oxwO/+W4
         1xiL2EwSh1cGbiLFgPs8d91TWFg180EIAkxP62nmvm1zc6148jWAb6IjYEODg7Kzmyi+
         oaNhzHAtQm7kpxjxDXtZXRvsTNkhlsEgtg7iXtkxbAtWY9v3Yhg6UfmXYsjA7wJJH89Z
         00Vw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842066; x=1798446866; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        b=Ynvtbs9MjuxKMfGYUDkb0uZfxliw07Sxi77JYJ/ZT5NKQ6ev4DycRB77SgyKa0PuLp
         lBo/lwS1JLv1nEvx3/EpEFsZKEqI21LQuDd95dKivga89A2ysis3Vb45Zp3bZ5GG6B4f
         QdhRc5u0W54ESMBCJHQ+2E3Lb452+0t8e4F5nAbhiRZuXVFdqGwhjjX23hizeBxSROWC
         tTPEAtHQXqOM8uPE6fjp7cm7UCtUMYHnl6wsEeh0FeeNVl48/cFZ7xV8UBUe3wD+vUfu
         xKJcap73dbGBio8aq+Xo+HBDSFKR8iq1d7gIWBdhAD5Sv7SdP7laLAT6VwJTyvh8WK6d
         s/og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842066; x=1798446866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        b=1lP7Rsg9lFMEEVEh6yuKb4zFsvrcLNFC/QJ95PzMuGeRGNArWC7IQWUafHduwgqMMM
         hklE6T016GTG8U+VYS7S11wwaJuqD6nni87JheBY2tvnY9hmQGdsCgd9qbobUqMggHqm
         JcvrrQTHJRL0kvr7IuzeUQUcpJ+WNN2eG6IQvCpPzHVPPmKuLGxy8cDMF1SuTY+7iTtf
         NYGN1gUiw4dwbhYvsh+lhGEcB145QiisGHHElWB8K/QIJige7KdgOTOVh7Xiup0xfZSg
         6VwC0B/bvM9uoofLttddbgdUzz8/1lUQyQ46W5T/dapR2N4PaedC1HjaQQtQXwQfrbDz
         w0lg==
X-Forwarded-Encrypted: i=1; AL+hErHYjYmNpUQUxBVm1qjsbBAu1rvcj88zqL0ggthzVQOvyDm/D6pqCdYr12bCndgHDm9GrKpPS5CDKxbL8djZp8JT@lists.infradead.org
X-Gm-Message-State: AB4q+uHfLAdrLUH76jntXV6NGH79ErhKADanXgiyY9gWjYuCe62epOsM
	BbuFmwlRIMA3tmyKxn9KX2uLk/WBUaAhlom3BAbkelrJQLXU6nZ1WVTuotXzjssLqlI34BIjU0B
	unFmYZitupAFaOvK88L3l/+lTf3AD05nTZR+hmcZ/g0kEaiAOX9GyXvQikPfxpC3kRbocsAUJNR
	VBIYCoJtsJDlVlZfgElYkgaRDdCkSD9ex4eZn/vxd8WrszVJTjCfhy
X-Gm-Gg: AZFdTZfVbljsjwdKVZc/TJepnMzZRjPHi+8HRH2RUMvlMAUmNssVmQW4IaA77hytKGT
	MgDgqkSh/Z6xK6V9EmCjq9LNMc/XyGLTEudv1BD/kHlN6LBwCYkFkMvQiTxE8sMdSpeWPjtCAmu
	PY2QLCghbzlSzHJo3yd9rZBqPNLeoK0ngcpw0N7EliaCYg9iYiB4HUkwfDLsboe7edGJv6tekyf
	mJGs7L2jc5KMCWslT3rmTpjEsp7ZqFt+OcL+bo9s7897qUulzWqnfK0NBgTxOLer/Af3EmiC6L8
	W1BpRSnBK4lBq9RYZ5iZkt22zKIyth+yopJAXZ0=
X-Received: by 2002:a05:620a:2989:b0:94a:9a16:e3e6 with SMTP id af79cd13be357-951def4f788mr1188934885a.26.1797842066372;
        Mon, 21 Dec 2026 00:34:26 -0800 (PST)
X-Received: by 2002:a05:620a:2989:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-951def4f788mr1188931985a.26.1797842065909; Mon, 21 Dec 2026
 00:34:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-5-14d1ca382e75@compal.com> <CAFEp6-0n2EZFjyZEqiZgXGNARJYdyNHKto0-y5aPRDPFsawG7A@mail.gmail.com>
 <4e54025ee70546f39babd5004ef03f1c@compal.com> <3c149736a33c4167a79f7075c0fdbac1@compal.com>
In-Reply-To: <3c149736a33c4167a79f7075c0fdbac1@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:34:14 +0100
X-Gm-Features: Aa3M54rIL9AD0hHV-gAv5hg4-D-DSBgBPk92kY-eeR4Hq-eMvCiHq1lY71rzobE
Message-ID: <CAFEp6-2Qwc6VNKjCSDTVG6u4d3Fr6OWaC-w1VNgjiXNWgcrNsw@mail.gmail.com>
Subject: Re: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
To: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        "Yu. Robert (GSM)" <robert_yu@compal.com>,
        "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX8r06a9m9RiBX
 UQIa51/qnEzNoT4/+/5L/IImDi8Dkm0m6x9a19tKFQbls0KzDgo4rRrRCUE2chWZAt/Vh/ls8iB
 epNrdOYmDLIBVbB9Y+AtVcokat1jfy8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX2Yx9PbWmsxjA
 quesVzxhGiP4kLGoUI/LkhKpsEW0zFkBlL7/tBvclY3gWW+2iWBU3M0Lbx6tFuubA4rkzKMhlqY
 OvdoWS5ymyB2ckPGxkYx+McN8Zab5yIb48Shfi63fXXEJyMw4wquaScM18ZkBr5jrwgLHMptdLz
 ezG/DNA4YHKFcyKlz/OrIx8doYegKzd9NhjjaoT2HoyEPHrHDN9BzrdhaY+XTItb1q6kJMLDhY+
 rF6Er4KV92m+xBRnEyxiBRbGpY7uEl32mzbKytfCwbvrj4MBKshAczK7OL8BLuhEIteWi9Mvi3d
 8QJqPzjovA/r5BzjmX6Vr3TOT3cr2iMxMJItI+5KNYW4vAQKZnW/X/rwkGVMsUWUg78vzBnyeWV
 oLsW9aNA9Nnhd80oH4MJ/Ik/WX5CVqbvVGfUDB6Z+OM0I9sybME2UaPFdQWjKRkxPwe5FSHWBkb
 GQ9SEw1/nKdtn3+IPNA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28e493 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=3D83DlupAAAA:8 a=ki05GnRKlmFDKk88b7kA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-ORIG-GUID: KXRInQiWhLkUCwz3PB5GHOYQA4dG23Yw
X-Proofpoint-GUID: KXRInQiWhLkUCwz3PB5GHOYQA4dG23Yw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210023
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003428_670665_C347F6D6 
X-CRM114-Status: GOOD (  27.93  )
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 8:06=E2=80=AFAM Wu. JackBB (GSM) <JackBB_Wu@compal.=
com> wrote:
>
> On Sat, Dec 19, 2026 at 9:25 AM Wu. JackBB (GSM) <JackBB_Wu@compal.com> w=
rote:
> > I assume I should address this in V16 by moving all the information
> > intended for Sashiko into that section and keeping the commit message
> > concise. Is that correct?
>
> Hi Loic,
>
> To make this concrete, here is the shortened commit message for v16:
>
>   net: wwan: t9xx: Add FSM thread
>
>   The FSM (Finite-state Machine) thread synchronizes the actions of the
>   other modules. Events from the device or the OS are appended to an
>   event queue and handled one at a time; after each state transition the
>   FSM notifies the modules that registered for it. The states are OFF,
>   ON, BOOTUP and READY.
>
>   The FSM also runs the HS1/HS2/HS3 runtime feature handshake: when the
>   device reports that it is ready, the host opens the control port, sends
>   HS1 with the features it supports, parses the HS2 reply and confirms
>   with HS3. MD and SAP each run this sequence, and the FSM enters READY
>   once both are done (MD alone on an MD-only device).
>
>   The other modules follow the state transitions:
>    - the transport layer is initialized on ON;
>    - CLDMA is brought up on BOOTUP, which allocates its DMA pools and
>      workqueue and registers its MSI-X interrupt, and torn down on OFF;
>    - the port manager enables the control port of the side that is
>      handshaking on BOOTUP and disables every port on OFF.
>
>   Registering the CLDMA interrupt is what makes the TX and RX completion
>   paths of the earlier patches run, so this patch also adds the interrupt
>   handler, the recovery from a queue error and the quiesce step that
>   teardown needs before the queues are freed.
>
>   A modem that resets by itself while the driver is bound is not handled
>   by this series: the device has to be rebound.

This looks much more understandable and readable like this.

> The removed details are covered by code comments or move below the
> "---" line. If this is OK, I will do the same for the other patches.

Yes, that's fine.


Regards,
Loic

