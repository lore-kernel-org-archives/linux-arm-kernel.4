Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF64606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 05:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xLzcb2pe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCeH7jLr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ELHf4ia4bo1g0hc+d2fpzdc27AuaKfG/u8XOUG2Z7R8=; b=xLzcb2peP0nXQM
	3mYvnkUykBHXitHxXZkVP6rcpr84w4yA/LJHZ6yyRIdW57a1guiDajd4Ae4JalCv/WACkt0YJ/WpC
	wC+zMLIVMOGGoLj08mPDsAn3XX/dCGqIj4xDOFIiiPEULTTzRsGMGFckZbeNAAbmovkpHWZoGKLR5
	Iru4tQpchtss3Euoh7hOfRpIvHy5/848IpUFisretVjQs/7bv+ezObi7IlDzd5jNawDCBjWL7Wbte
	OSAySNn34YSIsrdM2WHFfWAgq4hrj9Om4n0/RzosQFdBFbi+q3rHs4Q493QilAPaFclzJSqTRZyJ1
	lDXznduwJ7F6a/Ev1iGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Ar-0000000FlRE-1EXh;
	Thu, 17 Dec 2026 05:37:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Ap-0000000FlR5-2ReM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 05:37:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9933860615;
	Thu, 17 Dec 2026 05:37:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E7A01F00936;
	Thu, 17 Dec 2026 05:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485822;
	bh=ELHf4ia4bo1g0hc+d2fpzdc27AuaKfG/u8XOUG2Z7R8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GCeH7jLrvzowpfgixRgGcw6h5KbmQ5azCeLaiZFsGQ23I+JmAtsKbOfZ1z4F5RmEW
	 9IBccy3tf8r3QMS8hU9E8W7iM9cw85guI4i6QSzj/zjvrqAdCRP13zFi9wHJFec2Sa
	 2aBmHFqAl9BfWaBFEEhqKcuHTVR1+x9cWWsRJNNwUP51ojRx5lR3pHefXrbL6WrF1n
	 ft1xzm+UxDUnLtUjLyyUsmUo74f22aCpMD6cIwWkL7b19ateqBMv2GjOiX3+GAVJoA
	 nqt6QuFfApCBbURVjL4tHGjx75RVjMbWKYlDhsEP0svM/sZAqpdZLudLeDpFHibc7R
	 cTOt7GamIO8Yw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id DEDE1198003A;
	Thu, 17 Dec 2026 00:36:59 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 00:36:59 -0500
X-ME-Sender: <xms:-HQja2JsG2UZ63vekCuMbC4uuLNf-yhTP5SUE25ETIDLTzKGK2bpeg>
    <xme:-HQja48F9HEeXUuh2fMaIhtmdwDACa-Z07k_29utd2_Mqciyn_pjwE0G0RhCPloG6
    FSt6GVikFRA0ISw-oXMkqf4tPquE1izXqaBIQbqyZezkmfU5W8GgPsZ>
X-ME-Proxy-Cause: dmFkZTFi3ORmHUmHK2NreAdapgpAs4FVHGUQOG6JFIp3vk6qmEc5G6Nrn40of97QyL6bnJ
    iziHlDrbvOtLgMJdfECHitTkOgitBF7F+WX/6Vd1TUlaO3R2WztbSBxMYce0KmssBJMVJB
    CWyACjGkAXNFkgUOWBM7+WZUZGVsSBH6lBq3h5ZToEGkFQNdJt/MfSLzZieMAeuc2OCldB
    7fdXJdjITHOwYC+DouPgG0HgmPykIQIHEd7gp0p1Q1G2qXEg/eAKnlyOb+ME5ix0jMq2fS
    7R3u4tczyXgHF7KCmThl1JmVQ4fn4OqL6T+K8yUWMzV9wACrcqqnEYRljnqbk0lq7leMPW
    u002fA8JDRCaNSUspNVPdsWnsdaIpMaVCflJHxYhnELLvkyMrT3zXaeNeEG6al/YXt6V0Y
    mDasJ7y3VMHTyyOHMxngZU7MvVedJ1lEo50cPar8qHJrP0PefdGRJLF3J/F781YVuSvBt7
    3ycCcBVf2r6BLJ1oAyhL9cgoua3+nxP77KqyUqqK/h4eKpfgqUAWUTsG6wF3JFNPgTGDmx
    b8T4cbQlf/NNuRWR56g9VhFmqYP+SrXYpYqIkROK/wsqEPY+eSlaTxT601Y6O++RmRtEWS
    qv05Mt63WnRb6uOMGMnJt7tdjBlaVfeHWEEnFSlzqEjQmwyjGTrHjTN6GRNQ
X-ME-Proxy: <xmx:-3QjayRuu04mnMSLbHHT_qX6AMfeeGEuagxbPZmFZHjCEpn2AT5tUg>
    <xmx:-3Qja4u7Kugw6vTI6saQ3Cg1QrUnQDJE5XEcPcKpdx99evgiutFH6g>
    <xmx:-3QjawLCgYvvUKZbhN1UUhrkJu1v3P0A0sfxlt11bMimbbTDyUS3gg>
    <xmx:-3Qja8cw5z1YFz3NNfoLiYpvofwT0-YCdLUHLo6i8Y9zHsnkUspX5g>
    <xmx:-3QjayUxrFSfF_SZFqCarYivZVNmucKdEt_vjDLjsmZHi2Xsqohghv9H>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C80B4F80093; Thu, 17 Dec 2026 00:36:56 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AzD6FdsKMmsg
Date: Thu, 17 Dec 2026 06:36:36 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>
Cc: "Will Deacon" <will@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Joe Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org, "Mark Rutland" <mark.rutland@arm.com>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Miroslav Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
Message-Id: <51d6fe89-32e1-4f2c-b1c1-322c56cc33a1@app.fastmail.com>
In-Reply-To: <ayHmnm3AneidaUuo@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <ax_LyYftvekbzc5t@willie-the-truck> <ayBktu4oEAfNciYw@jpoimboe>
 <b332dfb0-3280-4b8c-8fb3-0524a483a769@app.fastmail.com>
 <ayHmnm3AneidaUuo@jpoimboe>
Subject: Re: [PATCH v5 00/22] objtool/klp: Port klp-build to arm64
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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



On Thu, 17 Dec 2026, at 01:26, Josh Poimboeuf wrote:
> On Tue, Dec 15, 2026 at 08:29:52AM +0100, Ard Biesheuvel wrote:
>> 
>> On Mon, 14 Dec 2026, at 22:53, Josh Poimboeuf wrote:
>> > On Mon, Dec 14, 2026 at 10:58:17AM +0000, Will Deacon wrote:
>> >> On Sun, Dec 13, 2026 at 11:27:52PM -0800, Josh Poimboeuf wrote:
>> >> > This is basically just a rebase of v4.  I hope to merge this set soon if
>> >> > there are no objections.
>> >> 
>> >> No, that's not how this works. Lack of objections just means nobody has
>> >> had a chance to look at this, or they don't care enough to review it
>> >> ahead of everything else.
>> >> 
>> >> The most likely reviewer for this would be Ard, but you didn't even cc
>> >> him.
>> >> 
>> >> The arm64 stuff needs to be reviewed before it gets merged, at which
>> >> point it will go via the arm64 tree.
>> >
>> > Ok, I'll split the series up and post the arm64 stuff separately as a
>> > prereq, copying Ard.
>> >
>> 
>> Since we seem to have reliable mapping symbols and a fixed instruction
>> length, could we omit decode_file() on arm64, and just go over the $x
>> regions 4 bytes at a time, and look for branch opcodes specifically?
>> I don't think klp needs more from objtool than that, right?
>
> klp also needs to be able to read special sections like alternatives and
> such.
>

So what makes those special for klp? Is it the fact that subsections are
not covered by ELF symbols? Because that is something we might fix just
for general tidiness.

>> Having to add annotations to the code and restrict what we can do in
>> assembler just to keep decode_file() happy is something I'd prefer
>> to avoid introducing on arm64 if we can.
>
> Hm, yeah, so I think we can replace patch 3
> (ANNOTATE_INTRA_FUNCTION_CALL) with a generic tweak in objtool, as klp
> shouldn't need to care about control flow.
>
> The ANNOTATE_DATA_SPECIAL annotations (patch 7) might also not
> technically be needed, if we were to instead hard code the special
> section offsets/sizes in objtool.  That's less robust, but also less
> intrusive to arm64 kernel assembly.  I'll look into that.
>

Could you elaborate? I think adding entsizes to sections with fixed records
is fine. Could the annotations on the variable size pieces be avoided if
they have a symbol with a size?

> Beyond those, at the bare minimum I believe we at least need patches 4
> and 8, any objections to those two?
>
>   
> https://lore.kernel.org/edcc0886152239b174458a34789321e0413940d6.1797232818.git.jpoimboe@kernel.org
>   
> https://lore.kernel.org/6d230fab226e2f47e8227006eaa6d145a822b041.1797232818.git.jpoimboe@kernel.org
>

No objections.

