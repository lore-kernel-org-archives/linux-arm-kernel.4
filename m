Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF154606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LFqnbCpF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7hGPT32;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OhO0CTol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=; b=LFqnbCpF13P3oG
	WSxxvomPw39uD0O7vXkyE4soRx2SYtBOcwNcdOuIszX9Ad3xlZjWyZ5LOrsqucS8xQWYecw0a82g8
	5Hk8qzsI81HYg8++YT0dQmohQsQLuAokJN83qyuLTmE+v++VKudGrqevpVQ5hDDu9y9tv2AnDRZE+
	+Pxk9/r1gfbxsMdPTD2jCXfM35nVgIZGt65eGtWdKgdP0+Oag9nKL6Y155tJAlcmeNlF78O6iSj74
	Z4CbdEZyWeMh/+VMHEYDm76nk/BHb10pXJmvUAIXdgYxn+4NT+2rWQecbUloysfRKlO98jFTkUOHe
	Mj/mUXTLGTYH8XyHYf/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHlS-0000000C8Of-3Jth;
	Wed, 09 Dec 2026 13:31:22 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHlQ-0000000C8OD-28IQ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:31:21 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASk571101043
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 13:31:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=; b=I7hGPT32gZZXqkRU
	0YMMsW52Ue7K8I3/lMfN2N8HkaaskvYZF4EgvpbSsCSocDMuRiptdg5M2t/maEv8
	7H/cz4SWLN4O25+tMytKnsLkemsTtWgx+ttiyQvdosgRqVDIrHFiR3bVkjLnney/
	uso7rzPY7pbL2rUXPQMgrYSWwjJge1Iqie4ke+2rPd54+e+nnqYq5V24SqxN2xXJ
	ui6RCFn3Sf4myXY8PSZoILga6utDFyK6Vw1TunJ3W0m17xObIsX6Ti0gZ2C4mGgv
	Onuj54sbdJg2ayWR+mhEi6HL/TxyhliT++MOLDG8KEi/OlPI9fHMcauujvHRWTt6
	vEJ4vg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93hkg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 13:31:19 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so9270715ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:31:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796823079; cv=none;
        d=google.com; s=arc-20260327;
        b=onje7xDFpyOC5ZukMkELciWpcKtS2LXEe9ryqf6pO0/rLR5/1aQDaWvEPSKic3E7pg
         M4NMJw+jIy6cU44RKCHrfb4s3PZFBXAyi/1IYuVmR7a5NLs6LkpfCn9DCEIEdFxuX6rz
         0eozJttC6twLUsgfDKGc2u/voico1lRuvUm19nSodsCyt4SjqSMtVG2gxzYmmlk8DuHy
         0oHYUelRi00Uv3PowKoUnHP1l93JCK6U84kGKK8Jt56sd7d05GwQzRetrQ2g3/3z51SL
         3UsENQ7KbY0gu5glDvfum7d0OkTGRReBliYAKzjutfFiGlCbnB5OI5t2uinilxVUQGta
         90bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        fh=KpjOcYMQ8+L1aL8BvkY4cEN2228vTQHZ9a8Tn8HiVB0=;
        b=LJF6hDM2A9BQNrL3cE0pp4sCLtfmHudmD3GJTIZIDjBZmYl2Fk6Susnt23QdUM8qYE
         6pHils5pbneDskuK0EP+bZoQvy00Cl50dAs8Rt16TCeWGJuH7DfkjfFKQ8fsIE1ZBrCP
         DtVIsmDuJd8+RlbT94MhYCot7+eB4vooqhcMrI9pd5uD44YV2gcXFHtNYcybo9Adlif3
         vcryuIn0hJCISZRU3RPnDVDFS591IWp4MRGSuJTpEsz0n6ftVPY3g4t8c90taEj3Gjky
         BzBR0Zyu4BeCXYp0Ajc1vDW5dI4v10XUywUxAdfgcR5Gvp+X5Oh/Sfv5zIEjtGgU6sW1
         oWfQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796823079; x=1797427879; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        b=OhO0CTolklEg7wcdvjwscldz7t89T6ro1WqiaIKflbXihMQUdGIrJ3K14M3efZYRkl
         fahWZTiOPL+LT9+VLPs1m0oZvhoBjjbOwCH3pzn/nNhKuA+OwDAFIB2z09Hb9XByJluc
         87h2C8S2LqPiuvvY5r6ldHYzCAYAgj2yhplZeZa64H8MubHMZXKVuiv6doaxEOXYqnB7
         VHidnRhVgiZlbqHlVY1T6xWd4iZmEV9rtAhKI3k0qYJl02FP4PsDhzmT5PJIKVKezwxl
         3qecC1sNT7BTKazUh45lzWEAUkijc68s9D4lFKsQhiixjKRs/Ean0rLclVwN6kiCcRGz
         kiPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823079; x=1797427879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        b=Xyhlin/sOn9E3wqyJrwjEdpmekO3mMAzrmW4yrMJ0w+OboSOQnEI7LBKihUm/1gB81
         xrc+eHzHuevErHUGUyAAqd64IFpH4ktQP4695eC4TmrKL04dsc7zKtz6GcWThYkxikXN
         yajhUikmT30lQKT9HZvrCcVxLaI9BhOIP1MWmcyHi8o7PPuFIy8RzWtuPt1NIk+v4IBw
         u4JYwi9TsekYnp7TbbKRCipdegtLZKu1G7rWAkwjIG/AvDBno/NnkZtouW8j0biGsrag
         MPnr5NvnJ9cONgwYMhTBwZL0HWr8VhMwFL1XEJZW/nm6hd3CXl5jsdMNFZ56nWfO0XWD
         sMWg==
X-Forwarded-Encrypted: i=1; AL+hErFPDbeHlG6gWAW8Cuunxj5a0kOezJNSwUhtFkdeWFgFLxXuEl2ZH/7fVyd9mom9rYR5XvykN5S3guJ7eJXl7V5G@lists.infradead.org
X-Gm-Message-State: AB4q+uEd3bdHkFrJ2y+muFKlqFKldvC1dbn1tCUSuXX1Nx0I1Kf0q8LM
	EsaNyCgTn1Wd6mbQD8hiHdps8kz1FrZFz3Ojp8gizxg2NSAI7tMF5oyLa2mb229VjLyYACSQnhl
	ngDeroJV7ybmE7Hc9kN3V1Nx2CpQlNi6or126tlPu90fPldXTisDNMCf4dt/fGZadbZ4r1KnH5x
	tz/u3t1nNPwLqquC4R2haVuQpZHy5BMjfLdQWwEcntSvBsE7HF1TWVz3fLmL7z
X-Gm-Gg: AZFdTZeTXh4Ri5vv+tHteRP/4T8nQ50dNEm7/nD5fYsErCjFcwPrn5gn9TCRcdQ2wlZ
	xFmiozpG+fR6NOuJtmz8gocFqdjuL7Bn+1v4BHpjV5h5TXDat8ldYyk7Klj3flzsxMH4ZP6zVGO
	BAEx/AYg0V/mL5LA73wfTjasOvA8fPgEowXSgY8RcbqZYbvRCSrDJUM/MPfA==
X-Received: by 2002:a17:903:2345:b0:2e6:136e:f264 with SMTP id d9443c01a7336-2f42c595e9cmr29791695ad.50.1796823078543;
        Wed, 09 Dec 2026 05:31:18 -0800 (PST)
X-Received: by 2002:a17:903:2345:b0:2e6:136e:f264 with SMTP id
 d9443c01a7336-2f42c595e9cmr29791275ad.50.1796823078035; Wed, 09 Dec 2026
 05:31:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
 <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com> <CAPx+jO-uXEgMr7LsyKgZJCBdZJUs6_yV0T5Edtj5A5kTxXR31Q@mail.gmail.com>
 <e82eb7fc-3acc-4eb4-bf7e-fb5626a9b32d@app.fastmail.com>
In-Reply-To: <e82eb7fc-3acc-4eb4-bf7e-fb5626a9b32d@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:31:07 +0100
X-Gm-Features: Aa3M54obne3Guc1168oV3_wP0f6kyfKi5N-jrrKQpLMsfXCtOlbFGu4Sot_s_8o
Message-ID: <CAPx+jO8ZeRhUu20ftUHo-8mDO-3vyn5bq0EWuS6bZq1PorJtuw@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a
 pending sync_state
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b195827 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=15mrJedtZrGEv3mqjZoA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX9M23/wQG0svA
 kulv98Ydc2+08GRlDS4ON/eZfNl6t+OgnJ50uNEnnFJCpoushu1ZQK6vod6dV+1iRS6FR+d3X2a
 IljvRr6YY+kRnj4B9r8BdEKxUB3jcDEmty6Bh6n21kiIhCmxxDiN4KbyBHQwsVv2Pz2heIGM8dM
 bQLdqbHtDinabbRTQv9hUL7gPdgzNsTBIYVjbtK1+cCAMCTpohZ7VoAHy3iKtb3ZEsTmhzj+mv2
 acsxx4fr9uJ2v/XlxEnyTn0heD5T8N9ihZavsk2UhG0cfYNt+UF1oY0FxtU+iKyf53U8eSt7dI1
 L8DHTU6WrhViuKZC2dk1ngxQ/iki6iA6vX48Uflbm2VGWsMm+BhTtsf6sXsS8KTpRCW5JdTHkUS
 /5W/jjlTvxcDYn8nzJEUs/Ozud7x1ccs+xMB+zaKLcnfkejj7O7WwVOTz5yoGC/86fnPapGfHbz
 bABpNvs1u8X8qx1scEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXyZxN6SK5ZWzB
 W9OAWBnxYJgLHgvpj/j/D1YeYTnAId/RNM+9fXvBsRcWM4CREil5NzgRn31l0LnYg1klnxqsNqs
 cCQtjb8tsx/zQN8iz5Gx0T+Z8COzeHM=
X-Proofpoint-ORIG-GUID: ziQWqnPthcgr-o62wkHmxY6AOwYbHgeC
X-Proofpoint-GUID: ziQWqnPthcgr-o62wkHmxY6AOwYbHgeC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_053120_664494_08F8AC9A 
X-CRM114-Status: GOOD (  20.40  )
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

On Tue, Dec 8, 2026 at 7:26=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Ulf,
>
> On Tue, Dec 8, 2026, at 18:51, Ulf Hansson wrote:
> > On Tue, Dec 8, 2026 at 3:22=E2=80=AFPM Geert Uytterhoeven
> > <geert+renesas@glider.be> wrote:
> >> On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
> >> > The message that is printed when a supplier is waiting for a pending
> >> > consumer may in some cases be misleading. More precisely, when a sup=
plier
> >> > represents multiple providers that share the same OF node, one expec=
ts that
> >> > it's the provider's device name that is printed, rather than the sup=
plier's
> >>
> >> ... the actual provider's device name ...?
> >>
> >> > device name.
> >>
> >> ... than the first provider's device name?
> >
> > It doesn't necessarily need to be the "first provider" that becomes
> > the supplier, as that depends on how the framework decides to assign
> > the corresponding fwnode that is used for sync_state tracking.
>
> Before this patch, it always printed the first provider, didn't it?

Yes, from the genpd provider's point of view, that's correct.

Kind regards
Uffe

