Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F43606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d75deoyy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k3ITnB4l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eUgHSZrV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=; b=d75deoyyrcCXPI
	ERZk5t+Fv9fYdaqt8dU2Jh2tOM18mhvQmpv9r15gJf8FHj9//tCf5U6Boq/BqBLxC1XSQMTY0es4b
	GRgYwXrREr3LqTI4jNjM5Xv7eQ99xIXegsgUQUtBj2OaTjsve8LWZVkiIsWTZ+ABMt0pR/VnoBSRB
	SdWLmtYOfLADYN6NBg04CtFd2YEF2/hiFH5QyTmfwvVDKlNAho0oNksCVksS4YPVArEyFPJZYD/DM
	PX1f3IMSPQKIFI/J3FrzlGAaKpjNQd4hFzQiyRY2WRX8v2I82oNObxWgknX2aaGH66938T09OiehB
	KyeKp7EmExy6CirHg5lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyoz-00000000YnA-2KD3;
	Fri, 11 Dec 2026 11:29:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyow-00000000Ymb-3ZBM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:29:52 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4Dc1483769
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:29:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=; b=k3ITnB4lmGnPpSuB
	/cvpa7I5lJdsn0V8wKDovNCQIR5RDag+2RGAXox4Zed9sjegWJTAx2bR+Q+q90sp
	9g6iI8yl/L74GOrk8HIUpwZwzdSr55iThW9Fla0GdH0DBxSfQna3mTb41R1ucffm
	VrUsmNTE9NZSh6y04aDpxkrMVUfJugnP71xVZUpdv9WtN4bH9sOAkHBarwFUCZll
	IeWishBfWXpE6YgKx0+zu8nZgDtZFqXD83fy3NSLXv0De/iKiBuJUQqBeg7RXoV2
	jvRYpGq+Oywv8DPO92sgoU3ouVqa5EamCEcIa1XxGSI3g7g/SDTgPJ9G3GvfjXUU
	6levtQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukh32p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:29:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04004edf1so5114625ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 03:29:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988588; cv=none;
        d=google.com; s=arc-20260327;
        b=LC5JMw+5ea7/oGFxQDAzteUBHoYVavDScd4+RRJT9QCp4iVD/GYiBW5rKIYq2x4PJY
         2Tl2kfRXEDhWMShqtq0oG6mi0JftsVyU50yrOLItH6rNbAn2tC+kaXqF8UZzT7QEyIeZ
         cR+1jgzH4G63yqwHaUdKu9+LxmF47oxCCRla7qU5jSrhqUkaOSSgjIsw/UUisRrPyUQ4
         khcJUSqDhxAUJvIHtFXjJYC9sD5MvjIrlyItnfNiLgsEVszbooH1OTCgPcI34sUAngQi
         UTrkGqYfgnK+80O4oP3X38988lklmzmuN/X1QSfvlIbNqQUHNxzURnKG7z5jNgVdTzhm
         3DRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        fh=eIceUJNeNh/L7ZDALqMXF+87/uA6k/aUDwHHXxsLuHg=;
        b=NhMwQ9FYqsB1OGvB8xCJDrZOOFJhPz+tbgk1a+Jg9l3X7e9P4tu89iXfz0rlO6PdST
         WCDchzJ1YyKqcxJBxXGDjSgI7gQDxPSCKwhcnNz1lyUcpX8Ycmd10kDGfuc77mgTw4vs
         NwmGNre7f+/XI3RT6nurdguOyXHJfoVGxA+O6a96SAbcyrS8gDVZJYWMFzZmqVy8ejjF
         wmT7f70Bl/UGrDMnUuFJqAda/fr8CUngwSwz/YwZN1metIPgKB5AbrxVSSl9VoY0aq/j
         bTddbjileORwBBzR7uG8EWO6QoRd1uLINaaN7zRtgwtQEGqFmgXqgMQL9ka9KAt+HzTH
         yAlQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988588; x=1797593388; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        b=eUgHSZrVLVHxptVOKxUe1GWYK5AhFD11lKzI/8rEmk6SMMwKf8mirSrcPnCW5i08HH
         EYh1uvtzBv+JCMIjIBfTq8w/oiEnlpuI6Im/lXO99et/usFBg/n77WC1ZHIcwiPSMq0E
         2YWNSgNtzY8127UDOgDnZQY4uDyu7s7fMhIFRNxCq9nCyudAeiKezOMQzSLBxCoN5KJH
         jdJ8TRr3k5t9ZRu/FEBMP76177io+ElLehYn7st3WuPqeeSy4a0ETrDgNJQI3HiNVDCe
         KQsYezwUxuhiLfe70IokHRuBux/jNWy2F4zMVrg89OUtrUje9VfT3Ki/FU35oSBHbkjJ
         5aIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988588; x=1797593388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        b=dwAEwKvWEllcy7DsubA/Lg7p4EDwTel7d6thwPyO7/jzhvT6T4A8inrkZcTmmMk0SK
         dFmWHwd1D0sPwdlKux+27q2ceWame6O73V1hk2/CSU/CWdBnxiz1j3XPFazKcRL8dPzS
         PqdrpPDDHO5Fxvjfi++H45buvqVZgkvKOOinSxRS09kKGcIS/dc/VqBWYVLIqZKBflQJ
         fjtdzVhKBWeRX7LBjsBDAZktnvAq6FzEoQi61+DkKQtPCuEt9AZTPofySnuJ1FA19xhc
         A0BQXQ1uB1KGNK0U+xxUwCPXkwk5W5bJABshTy57s1rhNm/CcaHHgq5crQ29k/Mb5Xbd
         udTA==
X-Forwarded-Encrypted: i=1; AL+hErF9swq6J/ksM8ZIj00T3hz9T47dSmOdPAvE5WbLkg6xS6ci1hHTwN4GR0OlKy2I5i7VVelE0dSeUU/TNzCxkKpu@lists.infradead.org
X-Gm-Message-State: AB4q+uGQCRETE+HWph3ThoYYx6xuHi03XXiZfRxC3n49sd4DSpX3ln5g
	6G5nHysTbjZU8tEWlqy1kiLJH2WqerNYcD/f7qB6PCikHvXXNe882Jrk+4OLjMtPyvwawp5QJlN
	FzXEROFqkmlzpMyfjCrR6zhwimshGv/U8wcQ5EEc0SHrKlGnVzuHQjdXmwUrrhBHcKfDPa6xO0x
	flwcojsupsD4fTFT25rVlQeGmwb9JuTDtxeLC0kJal21h1okvMGlUj
X-Gm-Gg: AZFdTZdYaUHjtKtYbqVW3wvNAwCwji5oqhZ0PWHRY6mrcvPTp9DiEYdR1teQtqRQ+IQ
	teVGcHfNYL1CQtbu4Olw+Ys5WA61x+hVG5YUtscUZrIko88VA26/W6g9ocSpkuqF2hvXntPjEzv
	huRUisCkwVGYRIpDvirP+hDpv7/427LY7DX3AUrYabJ+WhVXCN6Y9Egb7OVy/hUU0c+Wn/
X-Received: by 2002:a17:903:3c4f:b0:2e9:6c15:6b2f with SMTP id d9443c01a7336-2f47bb202d2mr23931855ad.25.1796988588200;
        Fri, 11 Dec 2026 03:29:48 -0800 (PST)
X-Received: by 2002:a17:903:3c4f:b0:2e9:6c15:6b2f with SMTP id
 d9443c01a7336-2f47bb202d2mr23931555ad.25.1796988587764; Fri, 11 Dec 2026
 03:29:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org> <20261211090722.GH49569@kernel.org>
In-Reply-To: <20261211090722.GH49569@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:29:36 +0100
X-Gm-Features: Aa3M54qlIjj0vBD5NPtuSPzK9VeAEFZzrwGznMHSLV_zD6u3Pyg4rmo68rQZ33g
Message-ID: <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Lee Jones <lee@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        William Zhang <william.zhang@broadcom.com>,
        Anand Gore <anand.gore@broadcom.com>,
        Kursad Oney <kursad.oney@broadcom.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Rafal Milecki <rafal@milecki.pl>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Guenter Roeck <linux@roeck-us.net>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
        Ulf Hansson <ulfh@kernel.org>,
        Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org,
        linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: m41UIxuQg_avAWMVmd1uVAQR1BUezbd1
X-Proofpoint-ORIG-GUID: m41UIxuQg_avAWMVmd1uVAQR1BUezbd1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX9s0eq4LEaAN6
 6sklBsrucAkHXlfu/Nw8g4ml30ReeZ/nYmtbV0EMl0SW2s7vSGOhc41iy8uWadXbEaD1jsheC7r
 10AThRfxuJngE9Apf1XnlFpwFMjzKj9ZcdY42znO21Z+/7fFYVOXcD9Un/P0TwwCF9Rm1cWXRhc
 ZSouHtf2meafmPcQARxO3L8qOnejF0NbEdquydXaz9/i9j1mQ8C2LKPXEaK64fE1q2pMFP1u3nl
 usxQmNJraAue64X9maIKzGqLAIgVv5RpE/dTZcz44le5bjbRpxpNZeAcoeV6R7/pIef1kGJmnIx
 n8FLlGri65lAKikDuG3fDh5bK9XhbdA+CDADyB9Z2z2q5KPL+9RJnOAvPWzKQI8YeX8f+ecgUKa
 Uq5IWthATGGLJbK6+B7S893jzOQu1apjNsw4vYCZAVm5K/DABp8y+tnTcV4Q40khacXWOdZpT6B
 RzfLMGnOk7EE4yzQpUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX+b5uDumCdAyv
 8hvTIUEKQq1evUSAE/0oD4DfFDQjkv5RH3y5ctEnMHo2sQikPL8E3LGj9zB5iLnvzw5hrzMxx2g
 opkBoYtTtkI8foCo+YhY0UfIl8xOop0=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bdead cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Bg_4OAC9WBOiayZL:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=x2PwglnII_wofU0jX9sA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_032951_001766_6C95EB40 
X-CRM114-Status: GOOD (  18.95  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:07=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> Enjoy!
>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-clk-=
hwmon-pmdomain-reset-v7.5
>
> for you to fetch changes up to dfd4a7553060162cdc220ef82fad72e2b3133abe:
>
>   hwmon: Add Broadcom PMB PVTMON monitoring (2026-12-11 09:04:06 +0000)
>
> ----------------------------------------------------------------
> Immutable branch between MFD, Clk, HWMON, PM Domain and Reset due for the=
 v7.5 merge window
> -----BEGIN PGP SIGNATURE-----
>
> iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsbvSAACgkQUa+KL4f8
> d2FOXQ/8CJhtdiYI+2nkez5ldqpKgtHXpcm1EVkFVj/meZRjxkv7GxHkog3yVzyD
> nd9mro18Ex0ZFeeSLF9J9nOORwxuAyq2DcHMJ6oou32S5ZB8QId3HUDkY4fx5dji
> Lz9I28HnB/iYz3z0c7La6/p3a12RCeyzh3zZpd0KQaxk1/W5tz7rL3YW68L2zKh5
> l19227qB8oAbTHwWx65dyDsaFNZy/xO8y8C5/uRiQ+Hcy0FqEbsZN8VtszuCIuPZ
> XzgtEo556A1ld/Gq5OQ8VFLflWzo9M6kIbAoPIniLlv5T70WoGFUlLpCM0a7qD0y
> IbEZJaGLZCqfveB00O7SB/4uMcVhZ2V5JaRamDVBDrZVY1DUjpvDAZZgM+TKg02D
> J2JeiDyc/4kKew9zCyH7yFVTuPUra7n4BCrpmY00AiU5dk4i1rjBhbBBzKnUnuwD
> Mr6I83KOlQO665IXGSaetu+1+mQyekxmVSZbjnPI0K2KFDqAERbY2SD16JF8pMzA
> WMKTgTI3hTY8CL7jRegPvwLgIa8dB5Hn1hhpaZhQH5Q1YCcqC7vnIbALspb8a1EE
> Kl34ujuBx5h3pa8fLN+qzyqqjOpOAyL06Spjn5OzQKvv6JWRMX/PedyiRfrzpzfJ
> c9oSr7whuh01R4OHEWTbQF1UoEpttNNxmhz49gVmAGpjlR3HI+c=3D
> =3Dz4AM
> -----END PGP SIGNATURE-----
>
> ----------------------------------------------------------------
> Linus Walleij (6):
>       dt-bindings: mfd: Describe the BCM6846 PMC complex
>       mfd: bcmbca-pmb: Add a shared BCMBCA PMC3 PMB transport
>       pmdomain: bcm: Add BCMBCA PMB power domains
>       reset: Add BCMBCA block resets through the PMB
>       clk: bcm: Add BCMBCA PMB clocks
>       hwmon: Add Broadcom PMB PVTMON monitoring
>
>  .../devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml  | 238 +++++++++++++
>  Documentation/hwmon/bcm_pmb_pvtmon.rst             |  53 +++
>  Documentation/hwmon/index.rst                      |   1 +
>  MAINTAINERS                                        |  15 +
>  drivers/clk/bcm/Kconfig                            |  11 +
>  drivers/clk/bcm/Makefile                           |   1 +
>  drivers/clk/bcm/clk-bcmbca-pmb.c                   | 382 +++++++++++++++=
++++++
>  drivers/hwmon/Kconfig                              |  18 +
>  drivers/hwmon/Makefile                             |   1 +
>  drivers/hwmon/bcm_pmb_pvtmon.c                     | 231 +++++++++++++
>  drivers/mfd/Kconfig                                |  12 +
>  drivers/mfd/Makefile                               |   1 +
>  drivers/mfd/bcmbca_pmc3_pmb.c                      | 291 +++++++++++++++=
+
>  drivers/pmdomain/bcm/Kconfig                       |  10 +
>  drivers/pmdomain/bcm/Makefile                      |   1 +
>  drivers/pmdomain/bcm/bcmbca-pmb.c                  | 279 +++++++++++++++
>  drivers/reset/Kconfig                              |  13 +
>  drivers/reset/Makefile                             |   1 +
>  drivers/reset/reset-bcmbca-pmb.c                   | 227 ++++++++++++
>  include/dt-bindings/clock/brcm,bcm6846-pmb.h       |  42 +++
>  include/dt-bindings/power/brcm,bcm6846-pmb.h       |  12 +
>  include/dt-bindings/reset/brcm,bcm6846-pmb.h       |  11 +
>  include/linux/mfd/bcmbca-pmb.h                     |  11 +
>  23 files changed, 1862 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/mfd/brcm,bcm6846-pm=
c.yaml
>  create mode 100644 Documentation/hwmon/bcm_pmb_pvtmon.rst
>  create mode 100644 drivers/clk/bcm/clk-bcmbca-pmb.c
>  create mode 100644 drivers/hwmon/bcm_pmb_pvtmon.c
>  create mode 100644 drivers/mfd/bcmbca_pmc3_pmb.c
>  create mode 100644 drivers/pmdomain/bcm/bcmbca-pmb.c
>  create mode 100644 drivers/reset/reset-bcmbca-pmb.c
>  create mode 100644 include/dt-bindings/clock/brcm,bcm6846-pmb.h
>  create mode 100644 include/dt-bindings/power/brcm,bcm6846-pmb.h
>  create mode 100644 include/dt-bindings/reset/brcm,bcm6846-pmb.h
>  create mode 100644 include/linux/mfd/bcmbca-pmb.h
>
> --
> Lee Jones

Alright, so it looks like you decided to pick up the bcm pmdomain
changes as well. I still don't have anything queued for that, so this
should be fine as is.

Rather than pulling this, I will just defer to queue anything for the
bcm pmdomain until the next release cycle, to make sure we prevent
conflicts.

Kind regards
Uffe

