Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C5A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 19:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yvhutktg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNQVg9s6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BCySzvxf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=; b=YvhutktgrMxl9+
	X//cvpJ53jVyqNV6M7G76eCciBKouenbxTynptscGPzwvd0ZX8FSCDh6h1ZjMdI3eQVqL+9tdnfKN
	Q6qntwHseMj0YCXISZ8lbowP1p1KzUSAXrUsthE5bdIeyZkaZAOwHuHRyOBODRwPnmJyd66+HPNDO
	e/GK44R8iEwVJfzZ3jmvO41il9skW83kkQVUsFYL2yw498vHYCu2v8oZxDl/uJ0QwNxX31mGakiaJ
	TeOTVnplXutPo+H+T3sZks5+jh1jR7LL0Dwu2tJ+LsF9rlgfw7ri4K9H6bJ9Us14/OzqaN79BakJp
	ywT0uC4hPZfGXxVQqkjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjpL-0000000GP4D-2STx;
	Thu, 10 Dec 2026 19:29:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjpI-0000000GP3Q-1teA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 19:29:13 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIVVkM1282407
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 19:29:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=; b=FNQVg9s6p2NLSAKp
	0LwAoKRxh94vh2GeUKWGRk9sal0SNUp/ri6aTLNPkceI3Jc/g6j0HlGpOGNLlV7K
	Y3/OcQT6kJMzH9zAQhZB6+v9EWUCO8oS3Mb85QUwv9NyAtiUnLRj1VC2bzxtIyrI
	wtjRYeMXwpovOl2z3UcgBWxEQai8YtpR21ow/P5m7yJpBvZcXvKaF4OiDZcIJk5H
	uurIf7iXOIL6Pdaufe22ifEzZ3es+9J8zBmVkJNKvX8TgTYnsDRbJQjeQd6THA5x
	jAr2zEd1xHnISsM1LvvQwOivmwFfpzHvvwwE6wTpQ1o8Ix+ZH/qiay0JrKCL9u8D
	wNdjCw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw169v73-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 19:29:11 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso96373eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796930951; x=1797535751; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
        b=BCySzvxf3dhnJv++rIPCAfMjX6IZBy4EMO9d3BQE94NcsbKBQIMY4WRGbSrALs8ZPT
         c4VUh5496O0xDrtctNxRDQOf7P0uTr+cAfcVI3XoHnakmEkQCimmzHJ+7IGL/OPuhFwq
         AGjQtl3a/RDkRyUttLf+l09xXz9YiPF32l8m/NWtm/TUvJyCgc1CmqiqjKwpk5Jh09Nh
         0jg/qUoutTT9dfWeLc40N7eOeCrOHQ8Pp0Leb3Yiw+rudjJXBitfPqGzzBaYSKlxn3d/
         5bTH/JFCvkY/upuhI5YecKc+rUKGGUoikxEoWnQGlPmwWWmL+XCzURNEOG7X7rQTasDL
         3U7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930951; x=1797535751;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
        b=gwh8VkwjQuO7KVlEbjzoFs+/VZ9ABplTzT4512WrCZIBQxr4Fu2wKgV/IEIdaHn2vk
         93aQ0+T6Ph4lq4ckTCjzH347C+751sxKqobg3a38DXeSn7fjrWVGSM8mfLNkUwFBAovL
         A3x4ECNWPsCLcazMobE7iGU0qM9iyhXoTkGeHbF/dLM/w+KC5XxjlsgRGtwY9jcH1i3J
         GKtgwdSGP3v58zPhMce/Ng8Y9JsxPr7pAGAXIG4Ld6pCRQm9vqW+//CpZfmtVuW+zQ0e
         1iAS2tJtXXFV5IEvrC2q9VOHDwagh5Vg7JeZGh1e3ZasPnwfXbyiOGqg8zEQat64ZxFJ
         RuJw==
X-Forwarded-Encrypted: i=1; AL+hErGZScdm+JoP6fMLzLz/Eyr3nirGYZf4HHFID7nqToU81yT9MBbb6V1aIAn/T9CFwDd5R1aQ+q/5ymashOhx4lrh@lists.infradead.org
X-Gm-Message-State: APuU4Z+CZ1kqRGQHFz3GQfhdVlmq7soYo3bcm6sLy+FuEYJGI9wf1Aaf
	4gjGR3dxLin1gdXbF7jMPy5ee2M++ZFiV7aUkO4PjUXzmRBRqCRkxdvVNVQ+4g1XU9QQbxo4qgL
	LU0U+ICCgYaEb5i0xH9uWPZJBePMinLodnJ2dN5Pq3/9XR4Wp+hEWMXjNl1GKVWAbczOl59AZEb
	tTEA==
X-Gm-Gg: AZFdTZcCYFlOgDPtKdef29nSE6NfIbApMIHY+4Ftc2Kcz5O6xy3GD/x5ZBEFTrlZNuw
	2KwIiuL8kqr75TbKVZRP+2h1NIE4XscTptyXRVea+dlzwb/HG3lvvpgI2CO+fMy+w40wmO0fUWw
	qAO88Apx30mjkCv1dvYildYXg8xtoAdXASs31EBtQ4KvTKfhcTWQebQYxZYbVSlAl4AIN6fspiq
	e7e53NaaSCfaFKTrASKG7GED31u0NjAhZqimh3CHbEvuxwYi7LsGRkuXW6+bVo1rMbE5JMm5Vwv
	Itxhs6j2Mx4Ud+4/hLgc2ZtbNezjjGK1aiMHPya0zZiYDhzFM3d30RH+hbdR9FMqiMV1oz2cozw
	QEzgb25t8C+SyWcqbBcErhUe/7NncqMFwkb4OPJTjUuPvBCgz5G05WXYzpvtb16Hk3A+/afFNiA
	==
X-Received: by 2002:a05:7023:c012:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b614ddf526mr420004c88.20.1796930950590;
        Thu, 10 Dec 2026 11:29:10 -0800 (PST)
X-Received: by 2002:a05:7023:c012:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b614ddf526mr419967c88.20.1796930950008;
        Thu, 10 Dec 2026 11:29:10 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b615774fcbsm470013c88.14.2026.12.10.11.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:29:09 -0800 (PST)
Date: Thu, 10 Dec 2026 11:29:05 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 3/4] firmware: arm_scmi: Add SCMI protocol support
 for MPAM-Fb
Message-ID: <20261210112905.000038a7@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfXwWn050fVqyvJ
 FiEA51uBSj69soRZwrblIejOAtvqj4QSCBzhhWLlFuFsRYdcO9FaMI+luvjeu53nlDSdu9qrYoW
 s4Wn5uZh3tzLkpm266tb5z1eeH+dwJg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX/Dy4m3/2U10w
 gCX4CHr9FAiXCfyqAv9LDICQb8LbcxrN9Msxl0gaWpjQEO3HJmv9BFSsIsRn7j2FFAIuxiH6Cbz
 oz3UuKoQcQagGXKGQIyKfcXyzP9AIQ0hVduX/lT3ysrbXQXqt1hO33Wssqu4NCs9IA8X5pe+0U/
 LKHlToonhJj9E3XP60CE13/xsbvqlPU9Jg0ds1mFecXna3S9OMRjunyFr16VG2k89u6LrC+V79C
 tF4yMmpEqiJ0DJ6bscEt20QcDVof881V1TgG8lDBHpLNPE0emYqK4lW160RzAqUD2OvFvog0iI6
 aqVf3bLTXOBEF46ONOAFcqLEZ2CxFbQ2FXfgNJAV4P6/QPYODms98s+UjMVjYotnZYlvVOrv2Tp
 /pSnpex9oefDCQc6gvny+rw3jmoZsU0ksORPZCiW49nk4+mdqjK5y8KBGsstUNqLy8Ik2ZjLw2K
 NPhNQV3uYNMjec1YQTA==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1afd87 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=WbP_ZxFIo42xTGbIn0YA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: agma1kdAezgF4HVxjvvLi37gEEjCC9-r
X-Proofpoint-ORIG-GUID: agma1kdAezgF4HVxjvvLi37gEEjCC9-r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_112912_502028_E84958A8 
X-CRM114-Status: GOOD (  20.12  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 19:34:18 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> From: James Morse <james.morse@arm.com>
> 
> The Arm MPAM Firmware-backed (Fb) Profile describes an SCMI based
> protocol to access "Memory System Components" (MSCs) in a "Memory System
> Resource Partitioning And Monitoring" (MPAM) enabled system.
> 
> Add SCMI protocol support for MPAM-Fb MSCs. Implement the
> MPAM_MSC_READ and MPAM_MSC_WRITE commands used by the MPAM driver to
> access MSC registers through the SCMI channel. Only version 1.x of the
> protocol is supported, as the message layout is only defined for that
> version. The version advertised by the platform is checked, as the core
> falls back to the version supported by the driver when it can't
> negotiate a version with a platform advertising a newer one.
> 
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>

This doesn't look like a valid sign off chain to me.  What was
Andre's role in this? Either Andre needs a co-developed or
if they handled the patch on the path to you, the SoB should
come after James' one.


> Signed-off-by: James Morse <james.morse@arm.com>
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> ---
> Huang Yiwei: reworked to provide typed msc_read() and msc_write()
> operations that build the MPAM-Fb payload in the protocol, instead of a
> generic message transfer operation.
Other than that, LGTM
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


