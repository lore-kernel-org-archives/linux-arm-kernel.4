Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99982606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=41sza69p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=QtsOrlK9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xO4ap32tVECa1o2IQFOVfJdvHCapxTHIx8meJ3tXzO0=; b=41sza69pj9fZaz
	g/JpZGQau6rhhUScA/NGFr7AJSxOd/duwIQ50ZMgNV5hFOv1wh/syOOqmWkJsgdiUY5CpP6MQDZF5
	JCrWIAVB3sK8hx1NyA9zmTghZmfMWJ9SGQYol/fRuEbw920eewQnHgMU3y3/0ngsaT4orxBPxsSdL
	et50PDJ5OCYJqPsRUBOAzNRotj733dj8xj7AEBlaecir/jZCkIT2Jl+kOUGSnUFXDj9yTQmV5FQCt
	sl80xgyc/tkLgws64XCFmbnxwZsAYm8FxAS0ambxGLvyV2Eiy+9uo2rZUHCZbEHDL/xPAvcuoNR1J
	R5cdZTEdx4Rt7aI9dB9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay09-00000009arr-24Gh;
	Tue, 08 Dec 2026 16:25:13 +0000
Received: from sender6-op-o14.zoho.com ([165.173.180.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay01-00000009ape-01W8;
	Tue, 08 Dec 2026 16:25:11 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796747093; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nwOSHmWqE7rnM8r8QbbOx4qF7P164kKlo/6btXZA+gKKSRaLpCleEqXZVOXcc96f1q+V/hHZ9+RaKO1r8Oq/Dp0Bv1jDX7/spN59PgMYzHCMv9uzjemwTgUNTBa8v1cxsoP333JD/6S7rgaSmeHSodi0/0zbSQtUM47L6el+pMM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796747093; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=xO4ap32tVECa1o2IQFOVfJdvHCapxTHIx8meJ3tXzO0=; 
	b=HFogmhoR1OnmA7TwoPtsYXsdj+rSuJKh1zOqDry0uDiW/Zcjw2TkZmfsfA+i/RlQAwhy5dMln+4as7jI9TRNWK4Ya1jpT+3d+UYm+KhfZ3991qoN66+BskJ2ruIPepqSENs3WZ9jWFpa2rLFntbRtvIJcYNqyp0lPp9SvjfOtuE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=QtsOrlK9fc1SKyixigQ1yUJvQFFTnIsjga2/75H7u1XaHLcYGnXudOtfVCGzc8JHInRPmKutmCYEp+6lJgCMpw1fMWg5J/qO1vkxKM49jdutc2zk5XCWw8H8JDlGHLP8OUPj9lIlWzqe8GcsU9NGuJfbL6IxhuqYRO8/z6eTGRw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=xO4ap32tVECa1o2IQFOVfJdvHCapxTHIx8meJ3tXzO0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796747088070577.0723967124311;
	Tue, 8 Dec 2026 08:24:48 -0800 (PST)
Message-ID: <2ebd4d2a-cbf9-4516-9399-f81304357a4d@collabora.com>
Date: Tue, 8 Dec 2026 17:24:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] media: rockchip: rkcif: Honour the requested
 bytesperline
To: Faizel K B <faizel.kb@gmail.com>
Cc: Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, libcamera-devel@lists.libcamera.org,
 Robert Mader <robert.mader@collabora.com>
References: <20261118203134.315591-1-faizel.kb@gmail.com>
 <20261118203134.315591-3-faizel.kb@gmail.com>
 <5f21a764-41f3-4515-871d-64e83bb44f89@collabora.com>
 <xf3wywxva4ogx7zn4urfkdgoldaamo673v2l5qm74trf6tjofx@g3gksm7mv2yr>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <xf3wywxva4ogx7zn4urfkdgoldaamo673v2l5qm74trf6tjofx@g3gksm7mv2yr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082505_120087_1D4E3C40 
X-CRM114-Status: UNSURE (   9.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Faizel,

Sorry for the late response :-/

On 11/26/26 21:33, Faizel K B wrote:
> [...]
>> In summary: I think this is a common problem, so there should be a
>> common solution. Reuse helpers, or extend them if required.
>>
> 
> Agreed. I noticed that some other drivers, e.g. rkisp1, also handle the
> requested bytesperline in the driver itself. For v3 I'll add a helper to
> v4l2-common that fills the format like v4l2_fill_pixfmt_mp_aligned(),
> but keeps a larger bytesperline requested by userspace, up to a maximum.
> It computes sizeimage with v4l2_format_plane_height(), so rkcif doesn't
> need total_lines and only calls this helper. Does that sound good?

Yes, that does sound good. Looking forward to it!

Thanks and best regards,
Michael

> 
> Regards,
> Faizel


