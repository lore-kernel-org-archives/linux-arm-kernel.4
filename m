Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C9C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nvYA7bYi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=eY8t4waI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFTAaygD;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HAMMzMjG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=; b=nvYA7bYi5HSTOz
	EKyQB3GJLw/ISZ8jbk6jChuk0VXRF76o68q68KnkeZ4bNNk0W51tJUFAQhaJAtOMSQXzVRxGGHrLi
	VAMdq5H0Z371g7prDR9p24A1d1rCOhkcBbPOQLxDEgrq6+dFhU6uBuD6dekARPbtSxx26DTzdGVhq
	RQt1yJhBU6tqZpYKNdzHqGAOhnLDrnI2WYSIy+GBRlDO6QMe1XCBuJ/CimGgEO0iQXbjTyayBI52p
	QQ0DFXAlfyi+QPA/9RC8IebV4SL5BCJ0NCHRAZrhPbhSW/PaEk4UBM8rB9RWZxvPfNv43aXwHZ4jQ
	G/Q0jMk2Z8QIP8xf9Qtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9HY-0000000GVFB-2YKv;
	Thu, 17 Dec 2026 11:04:20 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9HX-0000000GVEo-182y
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 17 Dec 2026 11:04:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=; b=eY8t4waIgwLO6cFcfYTn3YG71m
	Z/IfIjs8iJ4ifYfDQw9Qp0J3PI7CWfkEXQi5INEClDQmpO6VbTndQryRAtwEBolVv6gCQBj0CoYkI
	qa+yDgSKbId9jP/XuKaKVheJe/Px2/AQ0zGuDV0N6GW6NqxGYXuMTpstjRJsCnb2jVinNt1y0HGAW
	bUKnvSbvY/diy4KuBwc7xHstLWcsFpEe3mqYkC0xc8Sp9wiBqsa8upk94iM9TqpOn4+SDvW3qUFfY
	he+nNWuZj/00//qnNQZYRW6I296RqSwm9RgyzQ5C7023mUOfqamvNXGgr/cDtUUIPkarL3csJQ3UY
	EVOL6C6g==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9HT-00000007X2t-2iU2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:04:18 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoLcN4008406
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:04:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=; b=aFTAaygD+wk/uJF/
	Y9WC+51lLysLEUGXHGNZyANqTf04lkmkoDucNmp1jrHZFylSo4Q+2Geb1GT4PsCy
	TA6msA210zhkCCpCymAZOdDqANzYDesUU9LYSDsyfjusCRiwzfmrLv/2KyPXrYWO
	yUPdJRLHe1SibfSGxD68SNYwL4sKitrTYw+Kv9JtlUr6iG43AqNCnyGO9dWZrGvK
	mg6zM69ySTrrq5Eoh+ppIzCOgmkE2dX/tQSo28/cda1m4XfX6todWS9oaDP3xff1
	Utl/sF4+8743ywojp+03hmz0hpD5r9VXAw/3gSpqhzl+gTW6FEDIqVG7XQB7HRUv
	Skdc3Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8ajb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:04:10 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so446161a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 03:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505449; cv=none;
        d=google.com; s=arc-20260327;
        b=emUZWgE+gOew7kXhi75FHc2FD2kkajfX3dGsj+c/4ygX0Z2tsEl8AUT8jNleBzpi0U
         ZxHO6085C8oAkXGeU/xHi4n+pwzEBGSmCA4aiau3N3qFVNm/F2bW9YxEG8ivxjXMB+AR
         g96b0yA4811ytBxRw7ik+JG9I7u/Uo8/BcUz7ZZmxUTam38bvWoe42P+6pyJoEyeM6fU
         pTJInfa7dLSAFjCGk+KDwZZERab5im+RPb6YwfOjSJEA4g8ciCpOPW9PlUgU/7cBFHxO
         KxHcRB+FiPFoekRok3JeCD74vJlqUlgDu+Iwlt8u/yTHx0a2rcP4vC7aF1DbpJTBhMAw
         FHpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        fh=Nxdk6RGWKEIFTOTt2BXXTIiSYHF4BN2IIVoDWu1Z90U=;
        b=E68+3Uz4O1QHuihBjwOCjwBzwI3lEwauqcDv6r3fP8XnD6SZIGpr0OGaQOdDMYdJ6O
         +qeOQQVJC0y+PoEofxpHd76/m/RE/Zhl86WoyLSHTOERdwYN+daRyFEORYz7e4rzfB0V
         wdX+3pDBbaD9vW4xZxFDjC1mAUXjy0k6Z8wDobsEORKqNijYHzI1p/a5YMAcPTxSI+WU
         F4Vepv3oeFOTf9bw3ycUweRaMu3n+RM4Aq8UlzcMCH2d18cFcjdgNlK8np1rkEdF3N9i
         IzeKK1sO+rFAkBDqa2ePBrsXrKLKxT+PiZ4pzk2/wZSghyljNsqVP6V8GL64OJFvlI9V
         P+4Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505449; x=1798110249; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        b=HAMMzMjG8ErpS/guqDxNCq1kMa4oV3JRIcHqE7WH5jpZ7lOJ1APh/uH+VrcQBg/f9B
         4ZWOZedvPvcJr/N0KWQhVrT3WFagihaDi0uN6dCZ4tCmv4ltpIaBVq3CXln3DFho99mg
         H1fKsoVhmjDjVmI4B0Mj77RveuZp9LOO804vZhiMyOlFDlysBiGQbKdlc2h6uoGPa2//
         aQw5mCaj3Lp0jRI7Gk6sUGQx+44mpCI29Jx4O1+ldOf/EOA6hPSXUlMES01F0I4fCWae
         I+LqoYMegDTMRvvkl6t6PXV4HWWo6xfINSybbTlifphWzNWTIJhgcYWCzs0tv1r7Q94W
         4M5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505449; x=1798110249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        b=dGUBHG+NxoyOWGYGISS8QQ31unKdhTYe2+R3CiqiVgdyTSBxmBvDmx9/d0820JMeiO
         S2xRqLNKc+dF8Y5jbE3QJk7XHfYLI8BXfDWFFXxSWg47GwhZZXhzarjMbEEptd2rYFp8
         em4GOidIKACnkhOMYapYGYKYPVz6+AxbFlGUHXN0QWVERt4nnaL1tc8IgFx3mUUeRR3m
         GNfa+nL+AVHPfn9ME5CVIwuiXKQMWXYSnW8LP000OrX6SJUTuGYRr5WQcbAaEeGSaETM
         p+kh0olhT/rthl7klGKFkb/iC7sHqbMpG0Ze62syB+fwryM3ElcX0IVkaxoN3775MTu+
         LN5w==
X-Forwarded-Encrypted: i=1; AL+hErHB9NJlHNXTC9+GveqMgxjrdoPcTXhnBqS0Zh7bF4nMk+fp4fYqHpPoAScvmdryLEoN0yIYG/fzTchiqy+UR8Em@lists.infradead.org
X-Gm-Message-State: AB4q+uFiKjv3mJVzUIJ9IjQuBFidNXSLPQZuVooSYSCbOqZCgTzqz8ZN
	39sFI3ToQXVLIc1NSS8rShDgA6u6taTr61bxIS1c5bAueTqP/KM2QRDoBcSfWXCLIKL2cTaZz0G
	o1BRR6QqJC+BNwMYZIapE08INK/W9U5kIOUCDRzUNffRYFayO5UzQKSwBMpA4KkzzJ+tHU03oN9
	fzcCxxdc5qTGWQMqVoafKNhNulRCH8tPnwOx3N10u5LfqXMPY7RLl9
X-Gm-Gg: AZFdTZct2Lzg04LKWFwRqKDB9LEtJRYVdIEDXhy8WR+W9wPKJtBdzHp6S5aSAAuk/EP
	MeLqu9RGok/22Sw3bfB065nbk1WMrfl/NjC7deohVpye4WHUuG0IXiPtudiZicJa+9BnXJnjZiF
	sBS/7xgZkqf0mr7vp0LAsc0T76eOIeA/c7M7g5m6cfdNHngyLcdLEMZtgobPqBgL0+Infd
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr1718775637.4.1797505448889;
        Thu, 17 Dec 2026 03:04:08 -0800 (PST)
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id
 adf61e73a8af0-429e58fd8fbmr1718754637.4.1797505448415; Thu, 17 Dec 2026
 03:04:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
 <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com> <DNMIQF7HZ6IJ.2VVVDCVPCXM5@kernel.org>
In-Reply-To: <DNMIQF7HZ6IJ.2VVVDCVPCXM5@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:03:56 +0100
X-Gm-Features: Aa3M54onpF-dFiyDy-AIWORoT_Ti4qQg5Ne7pXWyie1oi3OlACyfcwXZoXgaKxA
Message-ID: <CAPx+jO80mWVdA_i65sb15DhrLh=2TLq7KcNEqsbbeOc2=euaKA@mail.gmail.com>
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
To: Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, Geert Uytterhoeven <geert@kernel.org>,
        Brian Masney <bmasney@redhat.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23c1aa cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=MBQc39Y7Z1S76KaSq8cA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: BF6WvorAhByJaPkoskT3sF09VD89-xqJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX+kUlHqH5efiI
 iI3zHUFBo9HTgXcJ+jlcTB5drnD1V2+a5QZGk2Pyxhjmbr8J7Mwfdwcg5roGrXhmiEa4iOQ/qXN
 +6bDZdKBKX5KuxLtWoRdmYgLNVzo1DQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX1Vp9S5c4Owr1
 0LJYtxzVfdjp32kAxLadANI0OiMN/o27EqCPGJOm1q2hZEnsGVGtv9E0qnoY31nErmOvper9MgV
 jXhSAGVXjHMnVwy5Qkhhf2wmcLF42zQ2qoiKK2QeMwZ7/hu18gPSLm69+hfyrX64sMR8PPXUKJk
 /7kuw7mm9B3eW0zTBgndixDIRpKro9OGVSs2uwn+se6WgiDvmUbeM4bsI5jSxZFXtyOCdnqh29u
 OTeSLxcQNsuqX+YG6avdshMzNPd80O3+HWwugDILVMTIxfz8yI+SYPZrMBVidVhVW5OZzjUFnBJ
 X4iDriDCQ8cI0bPZx4erGr52iWcF6YSbbZ/Dv7hHOicM1p/zOofQgXlbgSpO7J85FLTmMcqzqUw
 LLWaLn0qbcMPvfHqqDluuuQeGsY9DIWMaVxXLi0BmWJZJOqwErjxillTRqkaNusaryYur1XjBX0
 yJCt1NjcM/dyAZazxoA==
X-Proofpoint-GUID: BF6WvorAhByJaPkoskT3sF09VD89-xqJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_110416_374706_A09943E6 
X-CRM114-Status: GOOD (  23.86  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:42=E2=80=AFPM Danilo Krummrich <dakr@kernel.org>=
 wrote:
>
> On Wed Dec 16, 2026 at 4:31 PM CET, Ulf Hansson wrote:
> > On Wed, Dec 9, 2026 at 2:25=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qua=
lcomm.com> wrote:
> >> Ulf Hansson (2):
> >>   driver core: Fix race between sync_list flush and driver cleanup
>
> I think this patch intermediately introduces a potential UAF in
> device_links_driver_cleanup() because it introduces a path that can reach=
 the
> dangling entry fixed by the subsequent patch below, which seems a bit
> unfortunate.
>
> >>   driver core: Fix use-after-free for devs in the deferred_sync list
>
> That said, it appears to me that simply flipping the order of the two pat=
ches
> does the trick.
>
> In fact, this seems even cleaner since we now introduce the helper straig=
ht away
> and simply reuse it in the subsequent patch.
>
> > Danilo, would it be possible to pick this for v7.5? There is no need
> > to queue this for fixes for v7.4 in my opinion.
>
> I applied it with the order flipped, please let me know if there are any
> concerns with this.

Makes sense to me, thanks for helping out!

Kind regards
Uffe

