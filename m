Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3F5606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l+E+iGNl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhSmb1aF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAJIArh2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=; b=l+E+iGNl9leZ26
	a/OuZ1knGwXlDAABi2SzlQlrsuxh+YK7NHrzZJwMZr+fMccDLbJhv4HHArIwOr2wzkiOc/eLQqVr4
	TLJ2OoprDT5gV0a/5qho4cgeQvhxEM4HeKJLbO8w3Ek+qhNHJHV3/L2wozSDmLM463pxnxH9vT0Cw
	Noq1b52n9Vz7V2AfwvFxR9SBgZoRqxkC6sO140QaL9XiAOYPRUXVdiPPzY6TcPMOfsAXGgfRhWL8C
	2DzddEIoycgbayRMhqGFV2RvEJ/7M+72W+3K92VfgOylj8cjK7P+h/RtS4f8l1G7VCVJoQhFPp9C9
	yYoan4/Eatc8/eXDUwZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyJP-000000043YD-0rYk;
	Mon, 30 Nov 2026 10:08:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyJM-000000043XM-2TJC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 10:08:41 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3eeO1431364
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 10:08:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=; b=LhSmb1aFlCnFs0vu
	iHm+bHoNM6xYePEMwPTDogYO0s7KdVJqukfh6aKgl6yEob13+PiHBlTG0ExEVHAa
	cEOiQBT5EGIr8ZfRW3hlgyooGWO6MO61SlRIxbrt0L6n7kRuqMkNoPM6zJtyMo2n
	eMhR3M2uHI0Sol0nH0kB4EGf4X7fgU9604+C09gxmAMnIBWAfgemOoFhQA0yOIr2
	kbS8v71CF7Mwjiiu7FWN1eeuoFD5sjnFBr35K5+nQcFgoXgRQ1WGErSw8FXolJy6
	nxnSqDA1KMYNHGpbs7JsBkrKaaIg/HAekJSNMbwIBduLUhg/TDJkCbMhmdr5hRsV
	/pKW5g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dr0jf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 10:08:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so1419890785a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 02:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033319; x=1796638119; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=;
        b=CAJIArh2Tb+d2+5XnUgqKZdqSdcsG6R35zj6A9i4dWEud/kImKuQAQVnIlqEMueU5M
         FrYt/Sa3XRfownGNJ+i8y4ZdFq5cQ29XYzbpeqtFnj+wo3X3so5BTybT4zSit237l1en
         VdKhQpi7LjF+h5jsFTXt5Jg1EehPtHwNTcYQqIYpI/I+keZQolkMGbUZzR+yCPi1u3q6
         jyw9LjK/qN0WtsT24olZwGq/scEbjhp8P8BN0/akz/VJbF+LaOz/3nII3T5mKDho+unn
         ceZmEI12MVyJu5fH+Su9HPtUD/rAYVqb4wDlBMsFB8HqOig+HWgKFRpx0uouH14/Cjos
         oMHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033319; x=1796638119;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=;
        b=YMRMC0+JLJxV9XsLaaP28ooXJ8+kgQBW/MkSTJK3DtaXnVSMRjycfxYHgPdvRHfkDt
         wZX6rMZaY8XR/bS+YqozxB/u+z6WPtNVxozKcSYwdHQw8jo4G074GnuF92hVoX7YOQqd
         q2vjLaxsppEvMwdB/LMpyRjaRrTc7bsQKns2kCZM/TtJgzprFYTUtUC8VEGAAZKUSuH7
         +/+Mb5HJ1P51i2PufYsJSh2N4DeFuPwhAGL/yv5LrmBgVqbmdteTkojA5IHTJiYxgYJF
         fMutcueRLz1jc7P2u8blXQta04Cfh8kJNxqTBZoI+ntb9w6mk30D6YsjXtZX6mY2GrTP
         2KLg==
X-Forwarded-Encrypted: i=1; AL+hErFpAyY0UARRvQ2M9CRWFIH1os1GXYEWSNfSmoBGxsPElKJiC1eYn4mFP6RAavIpRYayY2VELmVFYxQWACv5E1Yy@lists.infradead.org
X-Gm-Message-State: APuU4Z/o4wpA5ABe8eTSMYzHV2kIyEB8eujvmcSZ/OD6b32VtNWm1lMd
	ZkhlaYixVWSlD/x+f3X2iaPThiI3kn7l2HGXaeDK16BTHtClzX6a02V08CyKTTFsbfN0d7aFjco
	xpdNfbPJXw8TdJRZ8TKbpDaRvggB14/6KqHX5aUNYHWsOX57zrCemt9JEqYQiOitvhDs0iBSJMq
	9aEA==
X-Gm-Gg: AZFdTZfCbHbaiJxCFS1ngleuZ8oWXuF3os14g8Gq03fivYXET4wBavOjeLLTVhioqX+
	bzcjphwWgp4oDR7LTkOKZhS7A0dcqh7OqwIapkw1/D30iczQfvA20jH9/Zd+N7enHh1taXHfRac
	DfDff8JExzaaczeUeh2N3jK/o/mgN4Av0JykrNjrG9Xnd7/7za3Femv/lErpWQwE8yur6q1h/cX
	alPzDgPJuiK0PhwQgpkDqZJtDaBY/6ZSpZd0+BCBtgGCn0/FRef1pJrYtJ5eQdpccQKW+8GrKYN
	1TodAMDNjfOCgi7MnN1JxqtFDVDtk28SgmOYmssnkwc5hMpBc55GdJZRatJU5wnjabbGPtFx9dK
	98/BO0f0JeeKv7x3303+n+xzqCYSlryY65pigWCR9WYIV1yq7MRr03TRoOmAHZFppgzrWCNq1jV
	NY/20MyDJyuFyy2PjvZyKHBL/kb/jhEJ4AAKwVo+4IheB0snC7HUOlkZ2QxjsN6A==
X-Received: by 2002:a05:620a:8398:b0:93f:22f4:f0cb with SMTP id af79cd13be357-949bab1dae7mr6196481585a.43.1796033319094;
        Mon, 30 Nov 2026 02:08:39 -0800 (PST)
X-Received: by 2002:a05:620a:8398:b0:93f:22f4:f0cb with SMTP id af79cd13be357-949bab1dae7mr6196477685a.43.1796033318643;
        Mon, 30 Nov 2026 02:08:38 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm72877542f8f.14.2026.11.30.02.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:08:37 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, anson.huang@nxp.com,
        Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        kernel@pengutronix.de, festevam@gmail.com, linux-gpio@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] gpio: mxc: Register syscore callbacks after the platform driver
Date: Mon, 30 Nov 2026 11:08:36 +0100
Message-ID: <179603331233.17865.13065760526555563090.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127113331.390479-1-202300460064@mail.sdu.edu.cn>
References: <20261127113331.390479-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: vFop1sKq95PIipPwycNc8HMwz218AKUZ
X-Proofpoint-GUID: vFop1sKq95PIipPwycNc8HMwz218AKUZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX9m4vZs6wvoV4
 ZEW4doErkLeCTA9xxAv2m01fJEP6JTr4l/hsmWuGjNyDe3Y/eQzyEkVk6jjUPWoQmfPUV1cGX2L
 hlgImsap0FO3Ys/B1ndoqdqbRx2SPKo7paoRv3dBS04t3nXEL2hf/QPGJ3yHa8dS+n6bpy0QMyj
 pR96SqIqcY8E0rbF5cfEMv6cpH0ZloitvXSG+3HixWcC+fuq4jeNZkp4o1CqB71hukn6D0i1/ot
 ZBx0RAwtU+ehTbkvFzUqTMWX5e5MLBWQfSchYewFyQcYO56JE46wnRNTChzobXaswzZ1rcGQIaK
 AikSBX7lZpF4IXeTxlJXxNF+eYqzSG/S55xriWcPvAcBwas71/U/uR8wLZyeGx0DXJOT1/xDFeP
 4TYXU7IXY2mD5sVmJn7KPcdIlTeqDgRSsxo68bDJFd1fPml7W9oJCUigYnnAfRTBuzOrCO+/YgT
 89JIgXhA+gV2keYt5Uw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1qiVzHZ79RN/
 4x/0zRnnwvVZDje+sL966DcOW0IFQzf4MWkpyfq2+fsiZORZiUeuWopX+383yqei/gEEuqIoALV
 lt9zN/eZ3XynzSkP0Upp5hDd0V636LE=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d4b28 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=jWtIVrMFbp5EBqwyaxIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_020840_629190_22CDBA47 
X-CRM114-Status: GOOD (  12.37  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 19:33:31 +0800, Tian Xuechen wrote:
> If platform driver registration fails, module initialization returns an
> error with the syscore callbacks still registered. Register the
> callbacks only after the driver has been registered successfully.
> 
> This issue was found by our static analysis tool under development.
> 
> 
> [...]

Applied, thanks!

[1/1] gpio: mxc: Register syscore callbacks after the platform driver
      https://git.kernel.org/brgl/c/409a09dd6990f2b97871045a86b2f0cf2ea29b7b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

