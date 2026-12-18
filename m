Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A25F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Dxn3s40;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cz57CAMX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bvsRvhMg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=; b=1Dxn3s40nPM1Li
	Vs9Rgjg9wWFMLxLHF0mnRjfMY9zajh7fQBcQmc8OGuVaaBUxJiaOpoGT4ORjhkAObilidqs4Hzc5W
	8z1Ol8PGCbKUqJweTfmx28sX90l3q47EhssCLEMhjPZ8rH5+NBDCV5iJO6lFkvG7ab+dae8T9TTFM
	mUmxjrICOVwplH+QZwiAJBuD8OnbXlmmqcxxU5li3f83yaLS0j2UpeIper+Mm+kH65KYug73PcLQd
	zO919k8afFdCARV9LkOKyHZXo0gL/2tOnOKDD/ybyEuNoiQp5NUE0FU2gi1iy4KFoDzDg7h1GSHDg
	SCt14tbMgn7KlYrbULSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUMG-00000001qhF-3E9H;
	Fri, 18 Dec 2026 09:34:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUMD-00000001qf5-31L7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:34:35 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNPc2637393
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:34:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=; b=cz57CAMXl0RMor1U
	g0BS+LOT79pGYais1unXh9fMeZB//RuFdBnjmgiIxCpfJeXtXVTV6BwZjofYaYgO
	8NrMlyqKVZgwSwaPwJB/V/7IVaLaPMHBHuNQaSHUNP/QQfLVYCu7W3q53imiwR5D
	ncq2aghpAerw4CogN6N01PqM2SemvIgWDzwZirncTBDniuZLJNa+s3Jg+2V3gwFU
	uXx81XfHiDnlmsH427XsEso1eWIZbd2sBCfJA37ylDwuwN/bLQxzzj+4akxBXL8Q
	N6FPS4NbMe3ElsIY+RhZHCUjFrw1r8bOv4y3rt/XDjREI8i0E8UlZNWaH/Dod+U8
	1hb+xg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882wr9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:34:32 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b3ed724ecso52268085a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586472; x=1798191272; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=;
        b=bvsRvhMgUiWjQoTqY5wHgj5EM886ZHjiMozA+8aW8unfNxHXmONA/ZqzKB2w7zuRJT
         NxMNYHbJQzJA6P1xvtcgt5Yd1NZUMWfmMRUi+T7JXNnS2JUSFYwmzQMUy4fQQAyyiZa2
         7ZxZKsi4iEFuCFsiND2pgwEz+2JXW2mDr/Uw4+FbXL9MA3Oty17eAPvsM9sj3XUZWfSE
         qBAIBxQJn2m2NLJ9/eZC+yaWtAGqS83KZ5HBdvap/81WGDrRhNfFNbXemrcfYuvDoYPH
         I+ugGHcW9IiUHncQORbFhur1r/aSLzmeDwxjd2f39kf3YlNQawm9GPgLiztMXB5eGofq
         MnhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586472; x=1798191272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=;
        b=SR5ksycnAtf7gsk1yU2NaWZikgIFZiUtetJm1z7PzkejSROQqUEkMgTIlS0rUvI7R2
         VBEm96ClZJKlGN/eXjDJzeL4ZmFO9tn0+T3l6vpSU/qL8BGOGMdjNgYUkGzlEGw9Z4Ob
         jnmHuXRo1qa4alLuBUP8GJtKrTnbv/ytivmmueoUrmdYCV166N7A6fjXlteL3fcNA0TH
         9HCs4JHZAEHL4rxKz848dhMeptbJHZgpTo3LGXH8fDgKXHoiJ1NSv9VRnZmoGYONflFP
         xLWc7EsaSAt0pjC8eahkW/8tVr/AQYP+Ngxqo/8IoaEvC9gtIV4Q31gLNTwNvjxhK8rm
         LVTg==
X-Forwarded-Encrypted: i=1; AL+hErEI0bVi/e1vFvF8V5POKLzLiwpeyQggksFvBO9qYI2VgseLtDGdi8U0d5/dzIEBt15Zperuv2Z4555yjUSH4/ln@lists.infradead.org
X-Gm-Message-State: AB4q+uGMg8C8lW/skoi7QccS0e6ks/abkzT9rv2t8IAI8HWv/ds50JaH
	T3fOwQWqAGlkU2pLxD4/na3KaDyvVGw4IMPyxw0PhrMNVju67lRCgf36nDXQdyLQRPVQHWjVbBA
	CEuI/f0ylILB7pMAurfTBeiWWphZ/ZLmObr+IwiWRzH2IdfGgC8k4zKXhtL6M+JTc86tJy7W3my
	+PlA==
X-Gm-Gg: AZFdTZekP9FK/XxldCHIsJWDiBu9Ulj+gkTeLcmtdNfKF6wXWKBKvkDXAyNH5ziBB5r
	BadF8XZalhqi+rzSSXYskxk5EKDCmD/FHkUy/wbmRYFTmOBtpT9Y1mOon9zem79Yqo+3C/q0odz
	x8spAFkoIZA8RC3Hfr65RMWu+gsfGvEHDdprm3hZ7j2uGyv8NXc6Y09/lXTk2JOjmuplCLI/iBD
	2myThqVyMHxpO/Jogy15RdvDznr4AsIVtqtXFn4TF58qEmaOSLP+luq6+YnOs4Cqf6b0XVWHjnh
	pnYk8MjxV4yFK7viDzTAgzT54Fof2HrjQnuS2TnavQBsq2N1Z2IxPwH0t+CyLY2XEyi0FZZNKwB
	dehM+4/41vLdf+rbT3466b49VRLWP17YdTo4578DyPPyIHYKdnbhlRHTVz7g7x+MUNoJ7yl+kYL
	JbCq/Mdg==
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr849227085a.3.1797586471917;
        Fri, 18 Dec 2026 01:34:31 -0800 (PST)
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr849220785a.3.1797586471002;
        Fri, 18 Dec 2026 01:34:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c77fb58esm28804966b.47.2026.12.18.01.34.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:34:30 -0800 (PST)
Message-ID: <3d3f0b68-47b1-47eb-8021-20d9853f9553@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:34:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 04/11] thunderbolt: Walk router subtree for
 rpm_complete
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
 <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: yzdOZ-fohcdHz1236LaZ713to5wz6jXK
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24fe28 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=PQ7mStBXhqnSbPZw6d8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX65I9L0J5fYP0
 WoNLOZIxmPV7pdd4qmnWQHDAw4QDC/25z3kCXwvBN/JHl9JUikuNnvBD5ZQpzVIsi0EVy3sav78
 bYcxj4YOyCbyTuBqiU6r3vbmurRn2h5U4dxG0SdzRD0JyR0q4M4ND+enq5fd3Rsypd4q7+J2Il/
 n4f4Jz+RBGyuGHVNbuUwcLU2BNB0zyXwgiXJzoQmsf9bxMc7fDXEkK/Ej9w/dvCDPwS23kVOGUr
 v0zwf++ss6uH8lvFos7rpOT/pX8PjUBWeklAMIQ24hkCxSQ0+JCdzGn7HQQG+0gkQN55Bk6k0ch
 ycptCpg6774dDsVURCeu8mSLWbRxvlKDfj7diskeV6oQbgSY9VeFg9dYPFnHa5DeHuIxhpGkRB/
 cx5SFo0nSD7N9NFj4IKuwsGIcBvZGQKYhvb5kHMgGcfBpdLyO3ZYm+TY0AjmeD1bDF01xZJdWdd
 dc5nhEqOg1CvE478wbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX60lAnQ1DuZQk
 2GB1IQ0BnwZcY69au4/yPzQeIk1EBfd1AkZOVaCH2u7xeMxZrPf68XgjGfw8nBHrZqNwIEL02kS
 YorAUEXeF2KsLJi5Wth8Qm5AEpDS8iM=
X-Proofpoint-GUID: yzdOZ-fohcdHz1236LaZ713to5wz6jXK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_013433_885946_C937709D 
X-CRM114-Status: GOOD (  13.95  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, remove_unplugged_switch() in icm.c traverses all devices on
> the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
> before calling tb_switch_remove().
> 
> This global bus walk has two drawbacks:
> 1. It traverses all devices registered after the switch on the bus rather
>    than specifically targeting the child routers in the subtree being
>    removed.
> 2. It creates a direct dependency on struct bus_type tb_bus_type in
>    icm.c, which would require exporting tb_bus_type when icm.c is
>    modularized into a separate driver.
> 
> Update complete_rpm() in icm.c to recursively traverse child routers
> directly via tb_switch_for_each_port() and tb_port_has_remote(), matching
> the pattern used by icm_unplug_children() and tb_switch_remove().
> 
> This eliminates the bus traversal and drops the tb_bus_type dependency
> from icm.c. In addition, since tb_bus_type is now strictly private to
> the driver, move its declaration from the public
> include/linux/thunderbolt.h to the private tb.h header.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

