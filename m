Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADB260A2603
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GSbZmCuh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCEht0o4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NlJKZItw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=; b=GSbZmCuh/d1xXP
	6RamWPGehoZid3qTwl168jFHDMYY25fYrmN/A9xFrw5lZL7o75V0/8uY2lUZJyU59M+C717EQCcEy
	ylMOX2x0vZUisBvpOFL53srkBZE+cTqN9h27t4tmXztkx6r/rF6Bn/Rik9oFfu9dLNRFofQqPDDo4
	CbdbFeDBWt+MSVDsVbB8DUJt4sLZoaHr9SFHsOu+Hs8ZjXqVP0Bwl3QtymYEtPcjY+p8AAukvg7yY
	mjMQ/auGgSkcd7TnWNy/JhsqauCX4UNOgBHgQyZ+gKrlW8FJA7OWtF2/zYoSQCW5iLY7ka8OOZbB5
	qDoikbyB2n1KDOKdFm3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44w-00000007Jhy-39Ye;
	Mon, 14 Dec 2026 11:18:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44k-00000007JYV-3qko
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:18:40 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJ7M1079071
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=; b=VCEht0o489qpthQg
	7SRqOYhdfoX8WlqUQ+Z5707v6qG8CxEXwVrephpRcuBhP6JniEPnLZq1zCF1XXPl
	W9+giiyrjAqYYavQMeES/rXgAFAaLwXLL41d+Li5WuL69sH0ODTY36PGaP08wKJb
	cIeS+bU/QDKrfQwqq0PIAVlsyrS8qOj6gxXpUvi+ro5aDwKSAk37tnXIthE1BJoT
	kxo2lpcT1qBAS9huJnry7AhMCgZrY5O7jc6Hv62tSoCQ0rsmMS7ZcJgyiC7z/XaQ
	MW2uW1xCoq3CS+wt8FpDHuwX70JTovn5OsoNFe9U0gkwCg8C6zqKtZmQV5DYo5HN
	O+magQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr20y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:18:37 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a103a1c9caso1919818241.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247116; x=1797851916; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=;
        b=NlJKZItw7waKyor9VNl7Yaoz68hEHoBicd5na29C6PmXRgtqrbXHfjx049YlWT4DX4
         mbGHq5B5xIZ01o6JEInoxQ1XyffZws9Zsdv+1rP/n6PIz7QYODj/LvBnDAvmZDbGycwx
         2AT5p6ZkuRNIwWoJ/+0fS7lf/DW37t8vL++HHXkEIriIuuvzi7S2Oy2EzRxOOnrBA+3J
         C5rHBVFNvaa/fqx1HLAZqli6AWQty6Vn2bU7jB6Iwb72N1V7GWZ5xiliRi6/keuHgSXp
         WMPSj4u/UwNocGjZ4FvesDhDof+s829oEsT7sSYj9We5Cjm/ZUjTsl2rSttmAg+gh3zz
         EUww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247116; x=1797851916;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=;
        b=s+FjOtkhoFrYpH2YVLeoUugv+G4wEFpc5ksVFviv9pSZdUDUt7XrQMDKbJASpMsHMB
         qy85GHMfzzVTAJ93IiZWXF4Ew9bRwCZTYRWoqiLW1EiKTht/e1nE+ulOIZwj6Aw0cppQ
         bkUwu/NIQadtNU7mlYVxFK2s6qWkUdBwUZwB6RCx79VwwlDUMcUvdldRtOkd88lzcTIL
         raVyH3Q/DpaJ6dhyPuUNH8BHfscR3K7Z8BLEXtuuZqeXjoom7eM5O60pWFGtGAaSHTt4
         /WQFld/YoO9CwbaqZcsjHfAefjX7njLTFrvMvR1kJ+fxbcCxUci4gRytBeGIrNGwKymT
         kMiA==
X-Forwarded-Encrypted: i=1; AL+hErH3T/xnJ1mHOphqnIuDBIpQ8VLbkmyOyo9jaVEkkQ9syUkj185uTa3MTL9s74UbKxE83HHsCOsePX74QYYvSsp0@lists.infradead.org
X-Gm-Message-State: AB4q+uFxHAMMse2Sx4iaPwcPMzoX/xlggZuquNf1PLNJ+1kDoAxHTGWs
	pYaOxFG1zJkvFnX/YQ+KVTplKdIrja3jFhN03//iC0NepkWd3oIhPEqxHlCQxhACeII3XLqMkAS
	m2lPAMf7N7GLhJTdu2umlAcGut7L70lTqnHB3iYL5dEWDu/cppT0CjMAzNPAGM1foN8ioMNmdX6
	2Fk39aK2lXIw==
X-Gm-Gg: AZFdTZefhIm+t7KguG04qrZc3UnBibFeQDalm4M2N+ogyXfxzC6hV6NfQL5yU+N3TO6
	wV3+nviW7pyg4UYXUwzyrWxItNr76z4AoUUOaO4WT6hVpeQo5TyE9kqDNFp2vneV3+s6EPW7G1c
	YyqoZJlAZTreMVgE5wpXZiNEyTHOKOXfx2Afqamc12V5ic8XPc/CK1LU1Sixk8E4DsThPBQM3xC
	7NG8YVh/fPI5s9DjtMmYTircRG2doKrcahOttA+fdb9YwtH7XfA/y5nasfdzvdqg5r9QM0AYj1Z
	0x1v8OYYAwi6BmHjaljReH2Dk1u9Ot6d9Pdi87NwEeEppwxrTnB3vwqdLpI6cKuNyYO1h7TnhqD
	mSUIsL1j9PRYYROdiSUOR7FjOBufUfdlo22veQil1nAxoqiuKwxg+cPVQ2NTZ4lgdvC3rN8KUfq
	Y4JTBbjvkO
X-Received: by 2002:a05:6102:e09:b0:7c1:62d2:e18a with SMTP id ada2fe7eead31-7db8e1a2320mr3401691137.16.1797247116410;
        Mon, 14 Dec 2026 03:18:36 -0800 (PST)
X-Received: by 2002:a05:6102:e09:b0:7c1:62d2:e18a with SMTP id ada2fe7eead31-7db8e1a2320mr3401664137.16.1797247115709;
        Mon, 14 Dec 2026 03:18:35 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:35 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: abelvesa@kernel.org,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: sboyd@kernel.org, matthias.bgg@gmail.com, nfraprado@collabora.com,
        gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, kernel@collabora.com
Subject: Re: (subset) [PATCH 0/3] MediaTek SPMI 2.0 PMIF fixes and improvements for RCS
Date: Mon, 14 Dec 2026 13:18:19 +0200
Message-ID: <179724681408.601956.15794973031056793521.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX43P5xEQP3LXx
 EwO+8qMjL397hEktpMhzSazlCBxwob/j4ufe0uMKT8B1NtWoxZ6h4sx5S6rX6zBYVbyqDVMG89p
 DdZ/6KoJoNDeU5pLFS0bQd8nGjeGg+hZW4j0ptSkRXdYl2K+RkIfJC01sH8j6o8SCJmtpLN4w8j
 buvb5n5H3TtmVjaP0W+eX1m3ltvbgzxxieBE6uXeHK8C8C6nFSN1W8IQhd5+SBUWiBhrpobzLgm
 2YW6gonzaXnNdCa+8OyZwk8R2TVH4fa4NTsOhyY66haPC8xl/22fQN1QS3xVts8xtHeKYE8adz7
 5Z5p4j//TC20QCB/t6SJE4oYxG/GOIWZ3/m/ZnTUwbmgrrRJpSMUEKLe7FKYU5sY8z122uRWMcT
 Y07LpuNdn78m8Tu7nazRjjjdgSh79YYvoRyhD65n/ksTO6cOCB/7ClaIhI/YbDLzn5jM7mSe9uT
 +4OIAi+Y09CJOoOv4PA==
X-Proofpoint-GUID: 2_zbbPO7mVyTIysEeV8IAfd2AQL3VE5C
X-Proofpoint-ORIG-GUID: 2_zbbPO7mVyTIysEeV8IAfd2AQL3VE5C
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fd08d cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=f6TrSyLo-NIX-eIAxNoA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX7yjPxZvH8aVa
 ZQLYrAfhD0DREuClAU+IFs5W7oa1I9livV7eVwOFha/uoREvirydCKFu2+kfdjkgbKiftGO7FnY
 4HvsJqpWuiDfPkGrcFFStdYr9H3KKxM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031838_976406_6C0ACEFA 
X-CRM114-Status: GOOD (  13.63  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 11:34:37 +0100, AngeloGioacchino Del Regno wrote:
> This series performs a couple of fixes in the MediaTek SPMI 2.0
> controller driver.
> 
> Specifically, first of all, the bank register offset for the RCS
> interrupt was incorrectly calculated and would miss two interrupt
> bits (which never got fired in the tested platform - so that was
> caught by proof-reading the driver while doing other changes) due
> to a typo (7->8);
> 
> [...]

Applied, thanks!

[2/3] spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler
      commit: b05a50e2bd26eee7d30de307231ef5a80fb473e6
[3/3] spmi: mtk-pmif: Set up the SWINF channel before adding the buses
      commit: 234647ecc92cd6bea7588105ca1009ef1b2d82fc

I dropped 1/3, since Haipeng Lin sent the exact same fix two days
earlier, with the correct Fixes tag:

https://lore.kernel.org/r/20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com

The bit / 7 was introduced by ab1b3469fc28 ("spmi: mtk-pmif: Implement
Request Capable Slave (RCS) interrupt"), not by the multi-bus support.

Also, 2/3 didn't apply cleanly on top of "spmi: mtk-pmif: retain
controllers for removal", so I fixed up the context. Please double
check the result.

Best regards,
-- 

Abel


