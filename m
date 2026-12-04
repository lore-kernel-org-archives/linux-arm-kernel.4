Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3014C606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FMJk6fb2;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qVJ5MvJk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E9ePCS6ryGtcZvV4XlHuzVA9ze+UIiWaGhjfucjHZjU=; b=FMJk6fb2bLHw3LBJOj5jme6YY6
	04Tdgab2LTTtuQ2oKR0j1AGHJXNVsviqENt4FE7trOXdR4UiBGZam1jToA8m27ikd0WlR24aoALA1
	klBGuT79+fNF8yMxL5Kx9K4juVg12DD3SO/oJluM98jligbEXdJLh+TGrHIdbn5KxXWMcXXRmQOMy
	U4UXvzxkMc+mOSebfw3UVZ0ZO19coflECKk6e73nr3DO49+wbNSj0YTDS/yHhFZRbtnulO+r8+HJV
	yP+aVyDakg3fc0WMS8r+Fb2Ip8GY1owGskZyTopH+regpBQ/J1kZzTCoPATvKb0bTo9x5eWDIv35v
	YBjrLWOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRSr-000000009Wb-14qF;
	Fri, 04 Dec 2026 11:28:33 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRSn-000000009Vz-33Mb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:28:31 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ZNIT002492;
	Fri, 4 Dec 2026 11:28:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=E9ePCS6ryGtcZvV4XlHuzVA9ze+UIi
	WaGhjfucjHZjU=; b=qVJ5MvJkZZHHfd2W/DY2R0N35kShl5qaz1c0bi54mCrItn
	rWkUc5GyzKfRIZisstiSL2+XiGV8JWFpiFQJ4qzdsXcJIWhr2wl0VjiwRsCH7A24
	WsYUFOJ9+fhA5zOyGA+PBy0fVx+bLAqPAKxnUcHzFXvTP9rEYN5ADGygwKWsPI2t
	nRxBND61Hga4zDg2saB6VYdx7wNGe8zT8IjAct+mKuthwlXXfIxD5pSiIuP4WfJY
	iMANjNreHBaHUK9oQuDvE5bGZ0tFKQ40MUn7gM97WCYrpxxublZBEIKOiEwD1Ugx
	zgSRW9gQaAHU4RgAIMWXhL5f3Kn8mTig/DbjQyDQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghs7cq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:28:01 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJF152050921;
	Fri, 4 Dec 2026 11:28:00 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h9cj1w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:28:00 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4BRuBq47448500
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 11:27:56 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5F78820049;
	Fri,  4 Dec 2026 11:27:56 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 37C7C20040;
	Fri,  4 Dec 2026 11:27:56 +0000 (GMT)
Received: from localhost (unknown [9.111.19.133])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 11:27:56 +0000 (GMT)
Date: Fri, 4 Dec 2026 12:27:55 +0100
From: Andreas Grapentin <gra@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Steffen Eiden <seiden@linux.ibm.com>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>,
        Hariharan Mari <hari55@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Nico Boehr <nrb@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>,
        linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH 01/12] arm64: Prepare for sharing with s390
Message-ID: <axKh9IVloSuL1wbT@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
References: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
 <20261202-smccc-v1-1-48340e2737b6@linux.ibm.com>
 <86y0a5wb3y.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <86y0a5wb3y.wl-maz@kernel.org>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b12a3c1 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=-d-iYLNqqZi33NNaGtcA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5ZxzaHeJQzyD
 6mGKtIcgQNaUzeMJ6uL6JXprKfiFspxdetAXzVWtn10pKVvaB7iGICvu/uU04biV2PGSO2xbcTs
 eeQXe9edSxl363DSSgaqNcYGQZn9Wkw=
X-Proofpoint-ORIG-GUID: 6ueMnD_kq3YlbahRWVRoAkUlZPPt-O6X
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXwVztBVlzQWU5
 CMZkQTaYPht3Uo4qNl7reZ6EMNM06XStndwqhy+79MskkhBt/nhP1avph2i0MMFKDxsDZUfDLN2
 +3w5iQJ8jD/6fJq34wu8BrLcVEK+MLO2onWqwwhQpyRugRHA6weYbsABeSTwpcnzA8wBfzVJ85m
 26pNpeGVt+wF0g25X/ybX+7+uhHs9sqWuNRTnjNVKuUFJlETyJ+3d+QQn5TTRu1ldEOToPJlMNx
 oKEqLSNMRFIquYJr1GNt5ijMQ7/ZjIGahizzRoMqBKyGwBdQMrQGbI1YnYIXv/RSEYrtnYG1Yyl
 Kr3olSX2EHxCLiihfiPuugLy2+GW2BhwjP9eykBbvdWBKsDYjxTxbIvF1mslcjX1l3YSORHHMoh
 DTgp0ZZ4rivRJ1i43lP+dG1nypsXtfCaNEqm0zO5SeSE5VZiwHgeshtoHQ4l1MJ8LoWHNtcFcF9
 Jnp4pBkm37CURa25KAw==
X-Proofpoint-GUID: 6ueMnD_kq3YlbahRWVRoAkUlZPPt-O6X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_032829_918246_7F39EFBF 
X-CRM114-Status: GOOD (  23.26  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Dec 04 26, Marc Zyngier wrote:
> On Wed, 02 Dec 2026 14:11:39 +0000,
> Steffen Eiden <seiden@linux.ibm.com> wrote:
> > 
> > Add s390 guards for arm headers which reside in include/kvm. This allows
> > s390 to use headers placed in its arch include/arm64/ .
> 
> As I said in my reply to another patch, this isn't an acceptable
> outcome. If you are taking the full include file, you take it all,
> without s390 stuff in it.
> 
> > diff --git a/include/kvm/arm_hypercalls.h b/include/kvm/arm_hypercalls.h
> > index 2df152207ccd..5ce4c2d43f9a 100644
> > --- a/include/kvm/arm_hypercalls.h
> > +++ b/include/kvm/arm_hypercalls.h
> > @@ -4,7 +4,10 @@
> >  #ifndef __KVM_ARM_HYPERCALLS_H
> >  #define __KVM_ARM_HYPERCALLS_H>
> >
> > +/* s390 provides its own header view */
> > +#ifndef __s390__
> >  #include <asm/kvm_emulate.h>
> > +#endif // !__s390__
> >
> >  int kvm_smccc_call_handler(struct kvm_vcpu *vcpu);
>  
> The real question really is: why can't this directly target your own
> version of kvm_emulate.h? My hunch is that the problem is in the
> generated path:
> 
> $ find . -name kvm_emulate.h | grep arm64
> ./arch/s390/include/arm64/kvm_emulate.h
> ./arch/arm64/include/asm/kvm_emulate.h
> 
> Shouldn't the s390 path be arch/s390/include/arm64/asm/kvm_emulate.h
> so that <asm/kvm_emulate.h> reaches the correct file?

We tried this initially, but there were examples where a header with the
path ./arch/s390/include/asm/foo.h already exists, which would shadow
the generated header during compile time.

We tried to solve this with a bunch of unholy trickery in the include
paths, but in the end we settled for rewriting all the asm/ includes to
arm64/ during processing of the shared headers to separate the
namespaces cleanly.

The fallout of this decision is that actually verbatim shared headers
now disagree in their view of the include path.

Best,

-A


